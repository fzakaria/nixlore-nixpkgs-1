From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] erlang: limited upkeep
Date: Wed, 05 Jun 2024 01:05:51 +0000
Message-ID: <317311.rc1626794647@nixpkgs.nixlore.dev>
In-Reply-To: <317311.rc1626686733@nixpkgs.nixlore.dev>
References: <317311@nixpkgs.nixlore.dev> <317311.rc1626686733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317311#discussion_r1626794647
X-GitHub-Login: superherointj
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

I've decided to postpone this. To limit the scope because I don't want to handle the downstream atm. I want this PR to be a quick one.
