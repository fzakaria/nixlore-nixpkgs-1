From: "nyabinary" <nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-settings: 1.0.0-alpha.1 -> 1.0.0-alpha.2
Date: Sun, 27 Oct 2024 23:05:58 +0000
Message-ID: <350936.rc1818202858@nixpkgs.nixlore.dev>
In-Reply-To: <350936.patch.38286ed346b1@nixpkgs.nixlore.dev>
References: <350936@nixpkgs.nixlore.dev> <350936.patch.38286ed346b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350936#discussion_r1818202858
X-GitHub-Login: nyabinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-settings/package.nix b/pkgs/by-name/co/cosmic-settings/package.nix
> @@ -20,31 +24,32 @@
> [...]
>  rustPlatform.buildRustPackage rec {
>    pname = "cosmic-settings";
> -  version = "1.0.0-alpha.1";
> +  version = "1.0.0-alpha.2";
>  
>    src = fetchFromGitHub {
>      owner = "pop-os";
>      repo = pname;

```suggestion
    repo = "cosmic-settings";
```
- #277994
