From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] weblate: init at 5.6.2, add module
Date: Fri, 30 Aug 2024 10:33:20 +0000
Message-ID: <325541.rc1738391283@nixpkgs.nixlore.dev>
In-Reply-To: <325541.rc1735466211@nixpkgs.nixlore.dev>
References: <325541@nixpkgs.nixlore.dev> <325541.rc1735466211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325541#discussion_r1738391283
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

Makes sense to me, I'll change that.
