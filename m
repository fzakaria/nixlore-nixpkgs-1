From: "NotAFile" <NotAFile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/forgejo: document migration version restrictions
Date: Sun, 11 May 2025 18:43:49 +0000
Message-ID: <406169.rc2083592433@nixpkgs.nixlore.dev>
In-Reply-To: <406169.rc2083561011@nixpkgs.nixlore.dev>
References: <406169@nixpkgs.nixlore.dev> <406169.rc2083561011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406169#discussion_r2083592433
X-GitHub-Login: NotAFile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/forgejo.md b/nixos/modules/services/misc/forgejo.md
> @@ -24,6 +24,40 @@ Both modules and projects are likely to diverge further with each release.
> [...]
> +NIX_PATH="nixpkgs=https://github.com/NixOS/nixpkgs/archive/3bb45b041e7147e2fd2daf689e26a1f970a55d65.tar.gz" \
> +  nixos-rebuild switch
> +```
> +
> +If using a _flake_ for the NixOS configuration, replace the input:
> +
> +```sh
> +nixos-rebuild switch \

Yeah, listing those two options sounds preferable to me.
