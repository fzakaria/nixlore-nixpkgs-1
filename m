From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] abseil-cpp_202501: init at 20250127.1
Date: Sun, 06 Apr 2025 08:25:44 +0000
Message-ID: <391042.rc2030079206@nixpkgs.nixlore.dev>
In-Reply-To: <391042.rc2001881815@nixpkgs.nixlore.dev>
References: <391042@nixpkgs.nixlore.dev> <391042.rc2001881815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391042#discussion_r2030079206
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -8388,6 +8388,7 @@ with pkgs;
>        then overrideSDK stdenv { darwinMinVersion = "10.13"; }
>        else stdenv;
>    };
> +  abseil-cpp_202501 = callPackage ../development/libraries/abseil-cpp/202501.nix { };

I was able to build `pyarrow-cpp` on `x86_64-darwin` after setting the default `abseil-cpp` to this version.
So the SDK override is not needed anymore apparently.
