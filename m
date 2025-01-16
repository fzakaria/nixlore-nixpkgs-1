From: "jwillikers" <jwillikers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] comictagger: init at 1.5.5
Date: Thu, 16 Jan 2025 13:13:57 +0000
Message-ID: <361155.rc1918515641@nixpkgs.nixlore.dev>
In-Reply-To: <361155.rc1916475012@nixpkgs.nixlore.dev>
References: <361155@nixpkgs.nixlore.dev> <361155.rc1916475012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361155#discussion_r1918515641
X-GitHub-Login: jwillikers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/multivolumefile/default.nix b/pkgs/development/python-modules/multivolumefile/default.nix
> @@ -0,0 +1,36 @@
> +{
> +  buildPythonPackage,
> +  fetchPypi,
> +  lib,
> +  nix-update-script,
> +  python3Packages,

Fixed
