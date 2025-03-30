From: "daspk04" <daspk04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyotb: init at 2.1.0
Date: Sun, 30 Mar 2025 14:04:31 +0000
Message-ID: <394552.rc2020167488@nixpkgs.nixlore.dev>
In-Reply-To: <394552.rc2020138983@nixpkgs.nixlore.dev>
References: <394552@nixpkgs.nixlore.dev> <394552.rc2020138983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394552#discussion_r2020167488
X-GitHub-Login: daspk04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyotb/default.nix b/pkgs/development/python-modules/pyotb/default.nix
> @@ -0,0 +1,100 @@
> [...]
> +
> +    substituteInPlace tests/tests_data.py \
> +      --replace-fail \
> +        'SPOT_IMG_URL = "https://gitlab.orfeo-toolbox.org/orfeotoolbox/otb/-/raw/develop/Data/Input/SP67_FR_subset_1.tif"' \
> +        "SPOT_IMG_URL = '$HOME/SP67_FR_subset_1.tif'" \
> +      --replace-fail \
> +       'PLEIADES_IMG_URL = "https://gitlab.orfeo-toolbox.org/orfeotoolbox/otb/-/raw/develop/Data/Baseline/OTB/Images/prTvOrthoRectification_pleiades-1_noDEM.tif"' \
> +       "PLEIADES_IMG_URL = '$HOME/prTvOrthoRectification_pleiades-1_noDEM.tif'"

Updated!

Well I'm not sure why my `nixfmt` doesn't correct this, tbh I run it every time before commit.
