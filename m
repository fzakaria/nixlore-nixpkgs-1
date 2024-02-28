From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] adr-tools: init
Date: Wed, 28 Feb 2024 22:47:44 +0000
Message-ID: <287479.rc1506768071@nixpkgs.nixlore.dev>
In-Reply-To: <287479.rc1504583575@nixpkgs.nixlore.dev>
References: <287479@nixpkgs.nixlore.dev> <287479.rc1504583575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287479#discussion_r1506768071
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ad/adr-tools/package.nix b/pkgs/by-name/ad/adr-tools/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "adr-tools";
> +  version = "3.0.0";
> +
> +  src = fetchurl {
> +    url = "https://github.com/npryce/${pname}/archive/refs/tags/${version}.tar.gz";
> +    hash = "sha256-lJDzGkV8JTxBEzE+1jUu/L+PkklwowmghIiDO5wyXXw=";
> +  };

fetchFromGitHub must be used here to make sure the correct tarball is downloaded
