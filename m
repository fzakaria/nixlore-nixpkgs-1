From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arma3-unix-launcher: 413-unstable-2025-02-10 -> 420
Date: Thu, 01 May 2025 19:30:50 +0000
Message-ID: <393893.rc2070702124@nixpkgs.nixlore.dev>
In-Reply-To: <393893.patch.ef5267ea6199@nixpkgs.nixlore.dev>
References: <393893@nixpkgs.nixlore.dev> <393893.patch.ef5267ea6199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393893#discussion_r2070702124
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/arma3-unix-launcher/package.nix b/pkgs/by-name/ar/arma3-unix-launcher/package.nix
> @@ -11,18 +11,19 @@
> [...]
> +  version = "419";
>  
>    src = fetchFromGitHub {
>      owner = "muttleyxd";
>      repo = "arma3-unix-launcher";
> -    rev = "7d4bcb166da3bb64ef10af421619d0b00136ebd5";
> -    hash = "sha256-so7fjxESUAkQfO4hO5aQTzU5lHpeJlOOfEGp0Pb89sQ=";
> +    rev = "commit-419";

```suggestion
    rev = "commit-${finalAttrs.version}";
```
