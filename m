From: "zspher" <zspher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darkly{,-qt5}: init at 0.5.18
Date: Sat, 29 Mar 2025 06:55:09 +0000
Message-ID: <367614.rc2019738586@nixpkgs.nixlore.dev>
In-Reply-To: <367614.patch.ebeba5c57e3d@nixpkgs.nixlore.dev>
References: <367614@nixpkgs.nixlore.dev> <367614.patch.ebeba5c57e3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367614#discussion_r2019738586
X-GitHub-Login: zspher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/da/darkly/package.nix b/pkgs/by-name/da/darkly/package.nix
> @@ -0,0 +1,72 @@
> [...]
> +  gitUpdater,
> +}:
> +let
> +  qtMajorVersion = lib.versions.major qtPackages.qtbase.version;
> +in
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "darkly-qt${qtMajorVersion}";
> +  version = "0.5.13";

Darkly 0.5.18 has been released
`hash = "sha256-IwN6eZusfeGIEtdubpJpp1wrzToi0Umwi9jbXc4AF90=";`
https://github.com/Bali10050/Darkly/releases/tag/v0.5.18
