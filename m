From: "giang-nghg" <giang-nghg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.dxpy: init at 0.379.0
Date: Tue, 04 Nov 2025 00:15:23 +0000
Message-ID: <317131.rc2488225192@nixpkgs.nixlore.dev>
In-Reply-To: <317131.rc1840156945@nixpkgs.nixlore.dev>
References: <317131@nixpkgs.nixlore.dev> <317131.rc1840156945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317131#discussion_r2488225192
X-GitHub-Login: giang-nghg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dxpy/default.nix b/pkgs/development/python-modules/dxpy/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +  psutil,
> +
> +  # optional dependencies
> +  xattr,
> +}:
> +
> +let
> +  urllib3_210 = urllib3.overrideAttrs (

Added. Thanks!
