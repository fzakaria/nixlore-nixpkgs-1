From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] httplz: 1.13.2 -> 2.5.0
Date: Sun, 22 Jun 2025 08:27:05 +0000
Message-ID: <418861.rc2160263297@nixpkgs.nixlore.dev>
In-Reply-To: <418861.patch.ab365925cd1d@nixpkgs.nixlore.dev>
References: <418861@nixpkgs.nixlore.dev> <418861.patch.ab365925cd1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418861#discussion_r2160263297
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ht/httplz/package.nix b/pkgs/by-name/ht/httplz/package.nix
> @@ -11,16 +11,17 @@
> [...]
> +    repo = "http";
> +    rev = "v${version}";
> +    hash = "sha256-qinhdpm9eaTdpUk4ZZLaH1D/CZ22k4RisHu8clZCEGo=";
>    };
>  
> -  useFetchCargoVendor = true;
> -  cargoHash = "sha256-DXSHaiiIRdyrlX4UYPFD3aTAv65k3x/PU2VW047odH0=";
> +  cargoPatches = [ ./cargo-lock.patch ];

https://nixos.org/manual/nixpkgs/unstable/#importing-a-cargo.lock-file
