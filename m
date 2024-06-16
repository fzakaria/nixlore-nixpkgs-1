From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] river: 0.3.2 -> 0.3.3
Date: Sun, 16 Jun 2024 11:02:03 +0000
Message-ID: <320206.rc1641784920@nixpkgs.nixlore.dev>
In-Reply-To: <320206.patch.4e23d8eed0cd@nixpkgs.nixlore.dev>
References: <320206@nixpkgs.nixlore.dev> <320206.patch.4e23d8eed0cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320206#discussion_r1641784920
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/river/package.nix b/pkgs/by-name/ri/river/package.nix
> @@ -15,14 +15,14 @@
>  , wayland-protocols
>  , wlroots_0_17
>  , xwayland
> -, zig_0_12
> +, zig_0_13

those overrides should be done in all-packages,nix

https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/README.md#changing-implicit-attribute-defaults

since this PR didn't introduce this, this is optional
