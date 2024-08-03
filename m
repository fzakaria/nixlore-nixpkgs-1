From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] init compressDrv and compressDrvWeb
Date: Sat, 03 Aug 2024 13:55:17 +0000
Message-ID: <292324.rc1702779232@nixpkgs.nixlore.dev>
In-Reply-To: <292324.patch.bbd0655ae828@nixpkgs.nixlore.dev>
References: <292324@nixpkgs.nixlore.dev> <292324.patch.bbd0655ae828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292324#discussion_r1702779232
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/compress-drv/default.nix b/pkgs/build-support/compress-drv/default.nix
> @@ -0,0 +1,63 @@
> +/*
> +  compressDrv compresses files in a given derivation.
> +
> +  Inputs:

There is some convention that we agreed, you can find it examples here:

https://github.com/NixOS/nixpkgs/blob/master/lib/attrsets.nix

Alternatively our readme.md in /doc describes it https://github.com/NixOS/nixpkgs/blob/master/doc/README.md#documentation-conventions
