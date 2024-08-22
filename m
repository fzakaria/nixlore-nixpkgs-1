From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix: add nix-team to CODEOWNERS
Date: Thu, 22 Aug 2024 11:29:33 +0000
Message-ID: <336270.rc1726879457@nixpkgs.nixlore.dev>
In-Reply-To: <336270.patch.b6c51f78845f@nixpkgs.nixlore.dev>
References: <336270@nixpkgs.nixlore.dev> <336270.patch.b6c51f78845f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336270#discussion_r1726879457
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/CODEOWNERS b/.github/CODEOWNERS
> @@ -75,8 +75,8 @@
>  # @raitobezarius is not "code owner", but is listed here to be notified of changes
>  # pertaining to the Nix package manager.
>  # i.e. no authority over those files.
> -pkgs/tools/package-management/nix/                    @raitobezarius
> -nixos/modules/installer/tools/nix-fallback-paths.nix  @raitobezarius
> +pkgs/tools/package-management/nix/                    @raitobezarius @NixOS/nix-team
> +nixos/modules/installer/tools/nix-fallback-paths.nix  @raitobezarius @NixOS/nix-team

Considering the comment above,

```suggestion
pkgs/tools/package-management/nix/                    @NixOS/nix-team @raitobezarius 
nixos/modules/installer/tools/nix-fallback-paths.nix  @NixOS/nix-team @raitobezarius 
```
