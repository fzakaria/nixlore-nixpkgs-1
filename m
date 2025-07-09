From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] python312Packages.svgdigitizer: init at 0.12.6
Date: Wed, 09 Jul 2025 13:35:36 +0000
Message-ID: <423464.rc2195056612@nixpkgs.nixlore.dev>
In-Reply-To: <423464.patch.42cbb4f64d27@nixpkgs.nixlore.dev>
References: <423464@nixpkgs.nixlore.dev> <423464.patch.42cbb4f64d27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423464#discussion_r2195056612
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/svgdigitizer/default.nix b/pkgs/development/python-modules/svgdigitizer/default.nix
> @@ -0,0 +1,83 @@
> [...]
> +  # dependencies
> +  astropy,
> +  click,
> +  frictionless,
> +  matplotlib,
> +  mergedeep,
> +  pandas,
> +  pdf2image,

Looks like 0.12.6 [no longer](https://github.com/echemdb/svgdigitizer/blob/0.12.6/ChangeLog) depends on pdf2image (switched to pymupdf).
