From: "ralismark" <ralismark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pyfdt: init at 0.3
Date: Fri, 30 Aug 2024 00:03:24 +0000
Message-ID: <322590.rc1737520976@nixpkgs.nixlore.dev>
In-Reply-To: <322590.rc1714933197@nixpkgs.nixlore.dev>
References: <322590@nixpkgs.nixlore.dev> <322590.rc1714933197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322590#discussion_r1737520976
X-GitHub-Login: ralismark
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

I've added pythonImportsCheck. The package comes with a tests/ dir but it doesn't seem to exist during checkPhase -- how would I be able to run the tests?
