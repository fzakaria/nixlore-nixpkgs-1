From: "paperdigits" <paperdigits@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] art: init at 1.22.1
Date: Sat, 20 Jul 2024 21:41:44 +0000
Message-ID: <325162.rc1685540278@nixpkgs.nixlore.dev>
In-Reply-To: <325162.rc1667632105@nixpkgs.nixlore.dev>
References: <325162@nixpkgs.nixlore.dev> <325162.rc1667632105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325162#discussion_r1685540278
X-GitHub-Login: paperdigits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/art/package.nix b/pkgs/by-name/ar/art/package.nix
> @@ -0,0 +1,84 @@
> [...]
> +  CMAKE_CXX_FLAGS = toString [
> +    "-std=c++11"
> +    "-Wno-deprecated-declarations"
> +    "-Wno-unused-result"
> +  ];
> +  env.CXXFLAGS = "-include cstdint"; # needed at least with gcc13 on aarch64-linux
> +
> +  meta = with lib; {

Can you tell me why?
