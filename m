From: "DaniD3v" <DaniD3v@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sddm-sugar-dark: init at 1.2
Date: Mon, 10 Jun 2024 20:54:39 +0000
Message-ID: <298921.rc1633817344@nixpkgs.nixlore.dev>
In-Reply-To: <298921.rc1633327523@nixpkgs.nixlore.dev>
References: <298921@nixpkgs.nixlore.dev> <298921.rc1633327523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298921#discussion_r1633817344
X-GitHub-Login: DaniD3v
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/sddm-sugar-dark/default.nix b/pkgs/data/themes/sddm-sugar-dark/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +stdenvNoCC.mkDerivation rec {
> +  pname = "sddm-${name}";
> +  version = "1.2";
> +
> +  src = pkgs.fetchFromGitHub {
> +    owner = "${owner}";
> +    repo = "${pname}";
> +    rev = "v${version}";

Sure I'll avoid the templates but we should probably use sddm-sugar-dark as a package name because

1. It allows users to search for sddm an still find the theme
2. It goes along with the AURs naming scheme. See [repology](https://repology.org/projects/?search=sugar-dark&maintainer=&category=&inrepo=&notinrepo=&repos=&families=&repos_newest=&families_newest=)
