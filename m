From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catalyst-browser: init at 3.9.4
Date: Sat, 14 Dec 2024 08:11:59 +0000
Message-ID: <350552.rc1884970028@nixpkgs.nixlore.dev>
In-Reply-To: <350552.patch.54e441ee1ecd@nixpkgs.nixlore.dev>
References: <350552@nixpkgs.nixlore.dev> <350552.patch.54e441ee1ecd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350552#discussion_r1884970028
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/catalyst-browser/package.nix b/pkgs/by-name/ca/catalyst-browser/package.nix
> @@ -0,0 +1,85 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "catalyst-browser";
> +  version = "3.9.4";
> +
> +  src = fetchurl {
> +    url = "https://github.com/CatalystDevOrg/Catalyst/releases/download/v${version}/catalyst-${version}.AppImage";
> +    hash = "sha256-6t1RAxmRc/1fAQT4Qnd42kh3cxgRZr74k8gwebTb0Ic=";
> +    name = "catalyst-${version}.AppImage";

This looks like a no-op? (the name parameter is optional)

Suppose it doesn't hurt though.
