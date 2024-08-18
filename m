From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] python3Packages.notobuilder: init at 0-unstable-2024-08-03
Date: Sun, 18 Aug 2024 09:08:36 +0000
Message-ID: <333709.rc1720930541@nixpkgs.nixlore.dev>
In-Reply-To: <333709.patch.4bd737554e67@nixpkgs.nixlore.dev>
References: <333709@nixpkgs.nixlore.dev> <333709.patch.4bd737554e67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333709#discussion_r1720930541
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/opentype-feature-freezer/default.nix b/pkgs/development/python-modules/opentype-feature-freezer/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +    repo = "fonttools-opentype-feature-freezer";
> +    rev = "2ae16853bc724c3e377726f81d9fc661d3445827";
> +    hash = "sha256-mIWQF9LTVKxIkwHLCTVK1cOuiaduJyX8pyBZ/0RKIVE=";
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace pyproject.toml \
> +      --replace poetry.masonry.api poetry.core.masonry.api \

Use --replace-fail
