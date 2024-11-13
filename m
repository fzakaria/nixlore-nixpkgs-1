From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.dxpy: init at 0.379.0
Date: Wed, 13 Nov 2024 12:15:59 +0000
Message-ID: <317131.rc1840156945@nixpkgs.nixlore.dev>
In-Reply-To: <317131.patch.fe7db474291b@nixpkgs.nixlore.dev>
References: <317131@nixpkgs.nixlore.dev> <317131.patch.fe7db474291b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317131#discussion_r1840156945
X-GitHub-Login: FliegendeWurst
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

Please add a comment explaining the custom urllib3.
