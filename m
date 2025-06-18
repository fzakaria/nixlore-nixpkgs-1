From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.htmlmin: fix build on python 3.13
Date: Wed, 18 Jun 2025 22:42:54 +0000
Message-ID: <417983.rc2155650270@nixpkgs.nixlore.dev>
In-Reply-To: <417983.patch.2e3453d5cc23@nixpkgs.nixlore.dev>
References: <417983@nixpkgs.nixlore.dev> <417983.patch.2e3453d5cc23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417983#discussion_r2155650270
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/htmlmin/default.nix b/pkgs/development/python-modules/htmlmin/default.nix
> @@ -2,28 +2,36 @@
> [...]
> +    setuptools
> +  ];
> +
> +  dependencies = [
> +    standard-cgi
> +  ];
> +
> +  # pypi tarball does not contain tests

Maybe we should ask upstream for tags.
