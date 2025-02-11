From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] difftastic: 0.62.0 -> 0.63.0 and modernize
Date: Tue, 11 Feb 2025 19:43:46 +0000
Message-ID: <381237.rc1951492386@nixpkgs.nixlore.dev>
In-Reply-To: <381237.patch.146f02f7fb86@nixpkgs.nixlore.dev>
References: <381237@nixpkgs.nixlore.dev> <381237.patch.146f02f7fb86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381237#discussion_r1951492386
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/difftastic/package.nix b/pkgs/by-name/di/difftastic/package.nix
> @@ -5,50 +5,37 @@
>    fetchFromGitHub,
>    testers,
>    difftastic,
> +  nix-update-script,
>  }:
>  
> -let
> -  mimallocPatch = fetchpatch {

The `fetchpatch` argument in line 3 can be removed now
