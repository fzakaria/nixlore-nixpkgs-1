From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] resholve: 0.9.1 -> 0.10.1, ongoing cross fixes
Date: Sat, 23 Mar 2024 00:22:42 +0000
Message-ID: <297626.rc1536451231@nixpkgs.nixlore.dev>
In-Reply-To: <297626.patch.bbd4b0624689@nixpkgs.nixlore.dev>
References: <297626@nixpkgs.nixlore.dev> <297626.patch.bbd4b0624689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297626#discussion_r1536451231
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/misc/resholve/oildev.nix b/pkgs/development/misc/resholve/oildev.nix
> @@ -4,50 +4,30 @@
> [...]
> -    patches = [
> -      # Fixes several incompatible function pointer conversions, which are errors in clang 16.
> -      ./0014-clang_incompatible_function_pointer_conversions.patch
> -    ];
> -    # just for submodule IIRC
> -    nativeBuildInputs = [ git ];
> -  };
> -

py-yajl dep dropped upstream (replaced with a compiled internal extension)
