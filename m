From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnuradioPackages.fosphor: init at unstable-2024-03-23
Date: Mon, 15 Jan 2024 15:16:03 +0000
Message-ID: <280805.rc1452498975@nixpkgs.nixlore.dev>
In-Reply-To: <280805.patch.ac5f925c6cf9@nixpkgs.nixlore.dev>
References: <280805@nixpkgs.nixlore.dev> <280805.patch.ac5f925c6cf9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280805#discussion_r1452498975
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/gnuradio-modules/fosphor/default.nix b/pkgs/development/gnuradio-modules/fosphor/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +, libX11
> +, enableQt ? true, qt5
> +, enableGLFW ? true, glfw3
> +, enablePNG ? true, libpng
> +}:
> +
> +# There is a `gt3.8` branch, but it doesn't build
> +# We don't have a disabledForGRbefore, so...

That's seems like a nice addition for a prior commit!
