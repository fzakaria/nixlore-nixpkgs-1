From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkdocs-print-site-plugin: init at 2.6.0
Date: Wed, 04 Dec 2024 17:23:30 +0000
Message-ID: <340163.rc1869984007@nixpkgs.nixlore.dev>
In-Reply-To: <340163.patch.7723e827091f@nixpkgs.nixlore.dev>
References: <340163@nixpkgs.nixlore.dev> <340163.patch.7723e827091f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340163#discussion_r1869984007
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mkdocs-print-site-plugin/default.nix b/pkgs/development/python-modules/mkdocs-print-site-plugin/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  build-system = [ setuptools-scm ];
> +
> +  dependencies = [
> +    mkdocs
> +    mkdocs-material
> +  ];
> +

The package has tests, please make sure they are run.
