From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] iio-hyprland: init at 0-unstable-2024-07-24; nixos/iio-hyprland: init module
Date: Thu, 30 May 2024 02:38:36 +0000
Message-ID: <296607.rc1619753823@nixpkgs.nixlore.dev>
In-Reply-To: <296607.r2086994568@nixpkgs.nixlore.dev>
References: <296607@nixpkgs.nixlore.dev> <296607.r2086994568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296607#discussion_r1619753823
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyprland-iio/package.nix b/pkgs/by-name/hy/hyprland-iio/package.nix

Shouldn't this be packaged under `iio-hyprland` not `hyprland-iio`? Everything else seems to be named the former.

And the module expects `pkgs.iio-hyprland`, so it would be broken as is.
