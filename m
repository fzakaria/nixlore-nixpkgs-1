From: "chiroptical" <chiroptical@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] erlang: limited upkeep
Date: Tue, 04 Jun 2024 22:46:41 +0000
Message-ID: <317311.rc1626686733@nixpkgs.nixlore.dev>
In-Reply-To: <317311.patch.e73d7ffc6b9c@nixpkgs.nixlore.dev>
References: <317311@nixpkgs.nixlore.dev> <317311.patch.e73d7ffc6b9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317311#discussion_r1626686733
X-GitHub-Login: chiroptical
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/beam-packages.nix b/pkgs/top-level/beam-packages.nix
> @@ -17,7 +17,7 @@ in
>  {
>    beamLib = callPackage ../development/beam-modules/lib.nix { };
>  
> -  latestVersion = "erlang_25";
> +  latestVersion = "erlang_27";

I can't see why we shouldn't do this. Do we need to add a changelog anywhere for the new nixos release stuff?
