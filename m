From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] rustPlatform.fetchCargoVendor: init
Date: Fri, 15 Nov 2024 04:44:40 +0000
Message-ID: <349360.rc1843183070@nixpkgs.nixlore.dev>
In-Reply-To: <349360.rc1807382116@nixpkgs.nixlore.dev>
References: <349360@nixpkgs.nixlore.dev> <349360.rc1807382116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349360#discussion_r1843183070
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/fetch-cargo-vendor.nix b/pkgs/build-support/rust/fetch-cargo-vendor.nix
> @@ -0,0 +1,93 @@
> [...]
> +runCommand "${name}-vendor"
> +  {
> +    inherit vendorStaging;
> +    nativeBuildInputs = [
> +      fetchCargoVendorUtil
> +      cargo
> +      replaceWorkspaceValues
> +    ];

@TomaSajt
