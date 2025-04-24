From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gz-utils: init at 3.1.1
Date: Thu, 24 Apr 2025 12:20:04 +0000
Message-ID: <401219.rc2058257579@nixpkgs.nixlore.dev>
In-Reply-To: <401219.rc2058203056@nixpkgs.nixlore.dev>
References: <401219@nixpkgs.nixlore.dev> <401219.rc2058203056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401219#discussion_r2058257579
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gz/gz-utils/package.nix b/pkgs/by-name/gz/gz-utils/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +    gz-cmake
> +    spdlog
> +  ];
> +
> +  meta = {
> +    description = "General purpose utility classes and functions for the Gazebo libraries";
> +    homepage = "${core_address}gazebosim.org/home";
> +    changelog = "${core_address}github.com/gazebosim/${finalAttrs.pname}/blob/${tag_version}/Changelog.md";

`finalAttrs.src.tag` is a nice touch here 😄
