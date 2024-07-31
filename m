From: "renesat" <renesat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] datalad-gooey: init at unstable-2024-02-20
Date: Wed, 31 Jul 2024 12:35:27 +0000
Message-ID: <329403.rc1698435023@nixpkgs.nixlore.dev>
In-Reply-To: <329403.rc1695565231@nixpkgs.nixlore.dev>
References: <329403@nixpkgs.nixlore.dev> <329403.rc1695565231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329403#discussion_r1698435023
X-GitHub-Login: renesat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/outdated/default.nix b/pkgs/development/python-modules/outdated/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  build-system = [ setuptools-scm ];
> +
> +  dependencies = [
> +    littleutils
> +    requests
> +  ];
> +

Ok, maybe then use `doCheck = false;`
