From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] difftastic: 0.62.0 -> 0.63.0 and modernize
Date: Tue, 11 Feb 2025 20:39:45 +0000
Message-ID: <381237.rc1951570291@nixpkgs.nixlore.dev>
In-Reply-To: <381237.rc1951492386@nixpkgs.nixlore.dev>
References: <381237@nixpkgs.nixlore.dev> <381237.rc1951492386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381237#discussion_r1951570291
X-GitHub-Login: ethancedwards8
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

Oops. Thought I nixed it before.
