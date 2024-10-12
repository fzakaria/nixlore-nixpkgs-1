From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] mpc: 0.34 -> 0.35
Date: Sat, 12 Oct 2024 20:55:57 +0000
Message-ID: <347387.rc1797775709@nixpkgs.nixlore.dev>
In-Reply-To: <347387.patch.913fb6348478@nixpkgs.nixlore.dev>
References: <347387@nixpkgs.nixlore.dev> <347387.patch.913fb6348478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347387#discussion_r1797775709
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -31125,9 +31125,7 @@ with pkgs;
>      withConplay = false;
>    };
>  
> -  mpc-cli = callPackage ../applications/audio/mpc {
> -    inherit (python3Packages) sphinx;
> -  };
> +  mpc-cli = mpc;

I think this should just go into `aliases.nix`?
