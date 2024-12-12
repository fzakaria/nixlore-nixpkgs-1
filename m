From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/vpp: init module
Date: Thu, 12 Dec 2024 23:29:58 +0000
Message-ID: <347797.rc1883028024@nixpkgs.nixlore.dev>
In-Reply-To: <347797.rc1882909976@nixpkgs.nixlore.dev>
References: <347797@nixpkgs.nixlore.dev> <347797.rc1882909976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347797#discussion_r1883028024
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/vpp.nix b/nixos/tests/vpp.nix
> @@ -0,0 +1,132 @@
> [...]
> +# on another, and a VPP-powered router inbetween connecting the two.
> +
> +import ./make-test-python.nix (
> +  { pkgs, lib, ... }:
> +  {
> +    name = "vpp";
> +
> +    meta.maintainers = with lib.maintainers; [ romner-set ];

The module could have more maintainers in the future, it's also easier to read the name like this. The [package](https://github.com/NixOS/nixpkgs/blob/793cb18e02cb7f2a8139deb375a97b27e2c96990/pkgs/by-name/vp/vpp/package.nix#L122) also has a `with lib.maintainers;`, I'll leave it in here.
