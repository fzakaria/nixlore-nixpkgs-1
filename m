From: "MilesCranmer" <MilesCranmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/39] Get julia working on aarch64-darwin
Date: Fri, 07 Jun 2024 22:58:46 +0000
Message-ID: <317900.rc1631767719@nixpkgs.nixlore.dev>
In-Reply-To: <317900.rc1631107843@nixpkgs.nixlore.dev>
References: <317900@nixpkgs.nixlore.dev> <317900.rc1631107843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317900#discussion_r1631767719
X-GitHub-Login: MilesCranmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/julia/generic.nix b/pkgs/development/compilers/julia/generic.nix
> @@ -3,6 +3,10 @@
>  , patches
>  }:
> 
> +let
> +  pkgs = import <nixpkgs> {};

How should I call `runCommands` in this case? I’m sure there’s a simpler way, I just am so new to nix I don’t have immediate intuition for what to reach for.
