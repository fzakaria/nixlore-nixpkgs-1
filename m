From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python312Packages.monai-label: init at 0.8.4
Date: Fri, 22 Nov 2024 17:50:37 +0000
Message-ID: <352534.rc1854393913@nixpkgs.nixlore.dev>
In-Reply-To: <352534.rc1853646629@nixpkgs.nixlore.dev>
References: <352534@nixpkgs.nixlore.dev> <352534.rc1853646629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352534#discussion_r1854393913
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/monai-label/default.nix b/pkgs/development/python-modules/monai-label/default.nix
> @@ -0,0 +1,180 @@
> [...]
> +      ++ d.numpymaxflow
> +      ++ d.openslide
> +      ++ d.pillow
> +      ++ d.psutil
> +      ++ d.scikit-image
> +      ++ d.tensorboard
> +      ++ d.torchvision
> +      ++ d.tqdm

The latter should be fine
