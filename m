From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] geminicommit: init at 0.1.0, minipom: init at 0.9.4
Date: Sat, 03 Aug 2024 00:38:05 +0000
Message-ID: <331478.rc1702419557@nixpkgs.nixlore.dev>
In-Reply-To: <331478.patch.5f9f5cde9dab@nixpkgs.nixlore.dev>
References: <331478@nixpkgs.nixlore.dev> <331478.patch.5f9f5cde9dab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331478#discussion_r1702419557
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/geminicommit/package.nix b/pkgs/by-name/ge/geminicommit/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +buildGoModule rec {
> +  pname = "geminicommit";
> +  version = "0.1.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "tfkhdyt";
> +    repo = "geminicommit";
> +    rev = "v${version}";

```suggestion
    rev = "refs/tags/v${version}";
```
