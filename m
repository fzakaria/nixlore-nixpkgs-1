From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] treewide: remove env-vars from build outputs
Date: Fri, 11 Apr 2025 03:49:16 +0000
Message-ID: <397760.rc2038754652@nixpkgs.nixlore.dev>
In-Reply-To: <397760.patch.76c48d819fdf@nixpkgs.nixlore.dev>
References: <397760@nixpkgs.nixlore.dev> <397760.patch.76c48d819fdf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397760#discussion_r2038754652
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/davmail/default.nix b/pkgs/applications/networking/davmail/default.nix
> @@ -30,12 +30,18 @@ stdenv.mkDerivation rec {
>      hash = "sha256-45paGy6SfUFXK6vY8L4tHFYiio1/5ah9vTyGImdgwHI=";
>    };
>  
> +  sourceRoot = "source";

How about using fetchzip and get rid of the unpackPhase?
