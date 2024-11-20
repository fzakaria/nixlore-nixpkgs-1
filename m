From: "uku3lig" <uku3lig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reposilitePlugins: init at 3.5.19
Date: Wed, 20 Nov 2024 22:06:03 +0000
Message-ID: <355505.rc1851041580@nixpkgs.nixlore.dev>
In-Reply-To: <355505.rc1850293668@nixpkgs.nixlore.dev>
References: <355505@nixpkgs.nixlore.dev> <355505.rc1850293668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355505#discussion_r1851041580
X-GitHub-Login: uku3lig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/reposilite/plugins.nix b/pkgs/by-name/re/reposilite/plugins.nix
> @@ -0,0 +1,38 @@
> [...]
> +      self.callPackage (
> +        { fetchurl }:
> +        fetchurl {
> +          url = "https://maven.reposilite.com/releases/com/reposilite/plugin/${name}-plugin/${version}/${name}-plugin-${version}-all.jar";
> +          inherit version hash;
> +
> +          meta = {
> +            description = "${name} plugin for Reposilite.";

hopefully resolved by the ugly thing i wrote
