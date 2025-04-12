From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gz-cmake: init at 4_4.1.1
Date: Sat, 12 Apr 2025 21:15:34 +0000
Message-ID: <397794.rc2040742015@nixpkgs.nixlore.dev>
In-Reply-To: <397794.patch.33e25d6d5f04@nixpkgs.nixlore.dev>
References: <397794@nixpkgs.nixlore.dev> <397794.patch.33e25d6d5f04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397794#discussion_r2040742015
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gz/gz-cmake/package.nix b/pkgs/by-name/gz/gz-cmake/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +  cmakeFlags = [
> +    "-DBUILD_TESTING=OFF"
> +  ];
> +
> +  meta = {
> +    description = "CMake modules to build Gazebo projects";
> +    homepage = "https://github.com/gazebosim/gz-cmake";

```suggestion
    homepage = "https://github.com/gazebosim/gz-cmake";
    changelog = "https://github.com/gazebosim/gz-cmake/releases/tag/gz-cmake${finalAttrs.version}";
```
