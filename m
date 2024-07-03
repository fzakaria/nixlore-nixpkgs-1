From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] niri: add updateScript
Date: Wed, 03 Jul 2024 22:13:15 +0000
Message-ID: <324401.rc1664866626@nixpkgs.nixlore.dev>
In-Reply-To: <324401.patch.75ecdf96c1a3@nixpkgs.nixlore.dev>
References: <324401@nixpkgs.nixlore.dev> <324401.patch.75ecdf96c1a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324401#discussion_r1664866626
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/niri/package.nix b/pkgs/by-name/ni/niri/package.nix
> @@ -1,6 +1,11 @@
>  { lib
>  , rustPlatform
>  , fetchFromGitHub
> +, writeShellApplication
> +, common-updater-scripts
> +, coreutils
> +, git
> +, nix

```suggestion
, nix-update-script
```
