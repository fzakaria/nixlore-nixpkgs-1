From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.rio-tiler: init at 6.6.1
Date: Tue, 21 May 2024 12:21:51 +0000
Message-ID: <312708.rc1608233010@nixpkgs.nixlore.dev>
In-Reply-To: <312708.rc1608214455@nixpkgs.nixlore.dev>
References: <312708@nixpkgs.nixlore.dev> <312708.rc1608214455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312708#discussion_r1608233010
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pystac/default.nix b/pkgs/development/python-modules/pystac/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +  version = "1.10.1";
> +  pyproject = true;
> +  disabled = pythonOlder "3.9";
> +
> +  src = fetchFromGitHub {
> +    owner = "stac-utils";
> +    repo = "pystac";
> +    rev = "v${version}";

Why? prefix required here https://github.com/stac-utils/pystac/tags
