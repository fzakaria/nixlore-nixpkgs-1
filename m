From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] rustPlatform.fetchCargoVendor: init
Date: Fri, 18 Oct 2024 22:30:43 +0000
Message-ID: <349360.rc1807068669@nixpkgs.nixlore.dev>
In-Reply-To: <349360.rc1805425878@nixpkgs.nixlore.dev>
References: <349360@nixpkgs.nixlore.dev> <349360.rc1805425878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349360#discussion_r1807068669
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/mk-cargo-vendor-deps-script.py b/pkgs/build-support/rust/mk-cargo-vendor-deps-script.py
> @@ -0,0 +1,230 @@
> [...]
> +
> +
> +# TODO: support other repositories
> +#       or maybe allow getting downloadUrl through an API request
> +def download_tarball(args: tuple[dict, str]):
> +    pkg, out_dir = args
> +    downloadUrl = "https://crates.io/api/v1/crates"
> +    url = f"{downloadUrl}/{pkg["name"]}/{pkg["version"]}/download"

Can be an improvement later
