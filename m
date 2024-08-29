From: "daspk04" <daspk04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] otb: init at 9.0.0
Date: Thu, 29 Aug 2024 02:03:07 +0000
Message-ID: <325630.rc1735473508@nixpkgs.nixlore.dev>
In-Reply-To: <325630.rc1675561286@nixpkgs.nixlore.dev>
References: <325630@nixpkgs.nixlore.dev> <325630.rc1675561286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325630#discussion_r1735473508
X-GitHub-Login: daspk04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ot/otb/package.nix b/pkgs/by-name/ot/otb/package.nix
> @@ -0,0 +1,113 @@
> [...]
> +      "-DOTB_BUILD_SAR=ON"
> +      "-DOTB_BUILD_Segmentation=ON"
> +      "-DOTB_BUILD_StereoProcessing=ON"
> +      "-DBUILD_TESTING=OFF"
> +    ];
> +
> +
> +    propagatedBuildInputs = [

Thanks @SuperSandro2000 !

Currently those modules are not built with nix.
