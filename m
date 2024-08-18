From: "hzeller" <hzeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] manifold: init at 2.5.1-unstable-2024-08-18
Date: Sun, 18 Aug 2024 15:07:54 +0000
Message-ID: <335412.rc1720996757@nixpkgs.nixlore.dev>
In-Reply-To: <335412.rc1720913045@nixpkgs.nixlore.dev>
References: <335412@nixpkgs.nixlore.dev> <335412.rc1720913045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335412#discussion_r1720996757
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/manifold/package.nix b/pkgs/by-name/ma/manifold/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +    tbb
> +    clipper2
> +  ];
> +
> +  cmakeFlags = [
> +    "-DCMAKE_BUILD_TYPE=Release"
> +    "-DBUILD_SHARED_LIBS=ON"
> +    "-DMANIFOLD_TEST=ON"

I wanted it to be explicit, as `doCheck = true;` is set. This makes it independent of the defaults in the CMakeLists.
