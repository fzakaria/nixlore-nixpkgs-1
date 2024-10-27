From: "nyabinary" <nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-files: 1.0.0-alpha.1 -> 1.0.0-alpha.2
Date: Sun, 27 Oct 2024 23:07:09 +0000
Message-ID: <350941.rc1818205385@nixpkgs.nixlore.dev>
In-Reply-To: <350941.patch.fe3cfa05eaf4@nixpkgs.nixlore.dev>
References: <350941@nixpkgs.nixlore.dev> <350941.patch.fe3cfa05eaf4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350941#discussion_r1818205385
X-GitHub-Login: nyabinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-edit/package.nix b/pkgs/by-name/co/cosmic-edit/package.nix
> @@ -1,32 +1,28 @@
> [...]
> +, libxkbcommon
> +, wayland
> +, xorg
>  }:
>  
>  rustPlatform.buildRustPackage rec {
> -  pname = "cosmic-edit";
> +  pname = "cosmic-files";

```suggestion
```
This isn't necessary for anything, right?

Related:
- #277994
