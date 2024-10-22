From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3.pkgs.geoarrow-pandas: init at 0.1.2
Date: Tue, 22 Oct 2024 14:05:16 +0000
Message-ID: <349312.rc1810799322@nixpkgs.nixlore.dev>
In-Reply-To: <349312.rc1809501210@nixpkgs.nixlore.dev>
References: <349312@nixpkgs.nixlore.dev> <349312.rc1809501210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349312#discussion_r1810799322
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/geoarrow-c/default.nix b/pkgs/development/python-modules/geoarrow-c/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +    owner = "geoarrow";
> +    rev = "refs/tags/geoarrow-c-python-${version}";
> +    hash = "sha256-kQCD3Vptl7GtRFigr4darvdtwnaHRLZWvBBpZ0xHMgM=";
> +  };
> +
> +  sourceRoot = "${src.name}/python/geoarrow-c";
> +
> +  nativeBuildInputs = [

Done!
