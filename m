From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pyfdt: init at 0.3
Date: Tue, 13 Aug 2024 09:00:46 +0000
Message-ID: <322590.rc1714933197@nixpkgs.nixlore.dev>
In-Reply-To: <322590.patch.1ea385dfb1a2@nixpkgs.nixlore.dev>
References: <322590@nixpkgs.nixlore.dev> <322590.patch.1ea385dfb1a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322590#discussion_r1714933197
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyfdt/default.nix b/pkgs/development/python-modules/pyfdt/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  version = "0.3";
> +
> +  src = fetchPypi {
> +    inherit version;
> +    pname = "pyfdt";
> +    sha256 = "sha256:1w7lp421pssfgv901103521qigwb12i6sk68lqjllfgz0lh1qq31";
> +  };
> +

This is missing pythonImportsCheck or running tests
