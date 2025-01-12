From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kde-geometry-change: init at 1.5
Date: Sun, 12 Jan 2025 18:14:52 +0000
Message-ID: <373151.rc1912505277@nixpkgs.nixlore.dev>
In-Reply-To: <373151.rc1912504544@nixpkgs.nixlore.dev>
References: <373151@nixpkgs.nixlore.dev> <373151.rc1912504544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373151#discussion_r1912505277
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/default.nix b/pkgs/kde/default.nix
> @@ -12,92 +12,91 @@
> [...]
> -  allPackages =
> -    self:
> -    let
> -      frameworks = import ./frameworks { inherit (self) callPackage; };
> -      gear = import ./gear { inherit (self) callPackage; };
> -      plasma = import ./plasma { inherit (self) callPackage; };
> +}: let
> +  allPackages = self: let

sorry, auto alejandra format on save ^^
