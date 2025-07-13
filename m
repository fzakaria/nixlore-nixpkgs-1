From: "luftmensch-luftmensch" <luftmensch-luftmensch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fennel-ls: 0.1.3 -> 0.2.1
Date: Sun, 13 Jul 2025 20:03:46 +0000
Message-ID: <424893.rc2203509385@nixpkgs.nixlore.dev>
In-Reply-To: <424893.rc2203506854@nixpkgs.nixlore.dev>
References: <424893@nixpkgs.nixlore.dev> <424893.rc2203506854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424893#discussion_r2203509385
X-GitHub-Login: luftmensch-luftmensch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fe/fennel-ls/package.nix b/pkgs/by-name/fe/fennel-ls/package.nix
> @@ -4,20 +4,22 @@
> [...]
>      rev = finalAttrs.version;
> -    hash = "sha256-7NifEbOH8TDzon3f6w4I/7uryE1e9M5iYvqEb0hLv5s=";
> +    hash = "sha256-6ZbGRTBBRktudGVBZ+UMn8l0+wKa8f5dg7UOwLhOT7E=";
>    };
>    buildInputs = [
>      lua
>      luaPackages.fennel
> +    pandoc

@acid-bong Applied suggestion
