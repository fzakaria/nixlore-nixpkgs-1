From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages.rocmlir-rock: 6.0.2 -> 6.3.2
Date: Thu, 20 Feb 2025 21:36:59 +0000
Message-ID: <383761.rc1964373260@nixpkgs.nixlore.dev>
In-Reply-To: <383761.patch.e21a6bd44e4d@nixpkgs.nixlore.dev>
References: <383761@nixpkgs.nixlore.dev> <383761.patch.e21a6bd44e4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383761#discussion_r1964373260
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/6/rocmlir/default.nix b/pkgs/development/rocm-modules/6/rocmlir/default.nix
> @@ -148,8 +148,5 @@ stdenv.mkDerivation (finalAttrs: {
>      license = with licenses; [ asl20 ];
>      maintainers = teams.rocm.members;
>      platforms = platforms.linux;
> -    broken =

I think you might be holding it wrong.
