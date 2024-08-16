From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amdvlk: 2024.Q2.3 -> 2024.Q3.1
Date: Fri, 16 Aug 2024 17:18:47 +0000
Message-ID: <335159.rc1720111907@nixpkgs.nixlore.dev>
In-Reply-To: <335159.patch.7962e05ea35f@nixpkgs.nixlore.dev>
References: <335159@nixpkgs.nixlore.dev> <335159.patch.7962e05ea35f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335159#discussion_r1720111907
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/amdvlk/default.nix b/pkgs/development/libraries/amdvlk/default.nix
> @@ -25,13 +25,13 @@ let
> [...]
> -  version = "2024.Q2.3";
> +  version = "2024.Q3.1";
>  
>    src = fetchRepoProject {
>      name = "${pname}-src";
>      manifest = "https://github.com/GPUOpen-Drivers/AMDVLK.git";
>      rev = "refs/tags/v-${version}";
> -    sha256 = "kNGJWuWN2B4hEyRz2JFGSE8TiIdxujBOxF/T6nNek0A=";

can we not change this to SRI hash?
