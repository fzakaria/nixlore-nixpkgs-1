From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] mpc: 0.34 -> 0.35
Date: Sun, 13 Oct 2024 17:34:42 +0000
Message-ID: <347387.rc1798468275@nixpkgs.nixlore.dev>
In-Reply-To: <347387.rc1797775709@nixpkgs.nixlore.dev>
References: <347387@nixpkgs.nixlore.dev> <347387.rc1797775709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347387#discussion_r1798468275
X-GitHub-Login: AndersonTorres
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

Hum, OK.
I was on doubt since it is a traditional name, but it does not hurt.
