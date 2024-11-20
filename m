From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reposilitePlugins: init at 3.5.19
Date: Wed, 20 Nov 2024 13:12:23 +0000
Message-ID: <355505.rc1850293668@nixpkgs.nixlore.dev>
In-Reply-To: <355505.patch.616acf5388fb@nixpkgs.nixlore.dev>
References: <355505@nixpkgs.nixlore.dev> <355505.patch.616acf5388fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355505#discussion_r1850293668
X-GitHub-Login: pluiedev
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

This would make it so that the description would start with a lowercase character which is not ideal
