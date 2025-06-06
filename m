From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ocamlPackages.smtml: init at 0.7.0
Date: Fri, 06 Jun 2025 00:39:55 +0000
Message-ID: <414281.rc2131121573@nixpkgs.nixlore.dev>
In-Reply-To: <414281.rc2130146435@nixpkgs.nixlore.dev>
References: <414281@nixpkgs.nixlore.dev> <414281.rc2130146435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414281#discussion_r2131121573
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/hc/default.nix b/pkgs/development/ocaml-modules/hc/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +buildDunePackage rec {
> +  pname = "hc";
> +  version = "0.5";
> +
> +  # upstream git server is misconfigured and cannot be cloned
> +  src = fetchurl {
> +    url = "https://git.zapashcanon.fr/zapashcanon/hc/archive/${version}.tar.gz";

I'm not familiar with the safety of `fetchurl` do you have anything for me to read/reference?
