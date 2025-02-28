From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pcl: fix build on darwin
Date: Fri, 28 Feb 2025 08:12:59 +0000
Message-ID: <385701.rc1974987021@nixpkgs.nixlore.dev>
In-Reply-To: <385701.patch.0d1166e2bb2e@nixpkgs.nixlore.dev>
References: <385701@nixpkgs.nixlore.dev> <385701.patch.0d1166e2bb2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385701#discussion_r1974987021
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pc/pcl/package.nix b/pkgs/by-name/pc/pcl/package.nix
> @@ -82,11 +84,7 @@ stdenv.mkDerivation (finalAttrs: {
>      description = "Open project for 2D/3D image and point cloud processing";
>      changelog = "https://github.com/PointCloudLibrary/pcl/blob/pcl-${finalAttrs.version}/CHANGES.md";
>      license = lib.licenses.bsd3;
> -    maintainers = with lib.maintainers; [ GaetanLepage ];
> +    maintainers = with lib.maintainers; [ GaetanLepage usertam ];

Please, do this fix in a dedicated commit.
