From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] weblate: init at 5.6.2, add module
Date: Thu, 29 Aug 2024 16:19:26 +0000
Message-ID: <325541.rc1736630328@nixpkgs.nixlore.dev>
In-Reply-To: <325541.rc1735466211@nixpkgs.nixlore.dev>
References: <325541@nixpkgs.nixlore.dev> <325541.rc1735466211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325541#discussion_r1736630328
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyicumessageformat/default.nix b/pkgs/development/python-modules/pyicumessageformat/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  pname = "pyicumessageformat";
> +  version = "1.0.0";
> +  pyproject = true;
> +  build-system = [ setuptools ];
> +
> +  src = fetchPypi {
> +    pname = "pyicumessageformat";
> +    inherit version;

The motivation for this was https://github.com/nix-community/nixpkgs-lint/issues/21, it got addressed already in an earlier review.
