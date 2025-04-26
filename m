From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pyfdt: init at 0.3
Date: Sat, 26 Apr 2025 13:27:58 +0000
Message-ID: <322590.rc2061311538@nixpkgs.nixlore.dev>
In-Reply-To: <322590.rc1885499256@nixpkgs.nixlore.dev>
References: <322590@nixpkgs.nixlore.dev> <322590.rc1885499256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322590#discussion_r2061311538
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyfdt/default.nix b/pkgs/development/python-modules/pyfdt/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  version = "0.3";
> +
> +  src = fetchPypi {
> +    inherit version;
> +    pname = "pyfdt";
> +    hash = "sha256:1w7lp421pssfgv901103521qigwb12i6sk68lqjllfgz0lh1qq31";
> +  };
> +

The import check is part of the `pythonImportsCheckPhase`
