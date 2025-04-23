From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gz-utils: init at 3.1.1
Date: Wed, 23 Apr 2025 22:12:59 +0000
Message-ID: <401219.rc2056935102@nixpkgs.nixlore.dev>
In-Reply-To: <401219.patch.b9e4c667fd4f@nixpkgs.nixlore.dev>
References: <401219@nixpkgs.nixlore.dev> <401219.patch.b9e4c667fd4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401219#discussion_r2056935102
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gz/gz-utils/package.nix b/pkgs/by-name/gz/gz-utils/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +    cmake
> +    gz-cmake
> +    spdlog
> +  ];
> +
> +  meta = {
> +    description = "General purpose utility classes and functions for the Gazebo libraries";
> +    homepage = "https://github.com/gazebosim/gz-utils";

I think https://gazebosim.org/home is a more appropriate homepage.
