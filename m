From: "jhol" <jhol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sphinxcontrib-moderncmakedomain init at 3.29.0
Date: Mon, 03 Jun 2024 17:27:05 +0000
Message-ID: <305426.rc1624818400@nixpkgs.nixlore.dev>
In-Reply-To: <305426.rc1623661906@nixpkgs.nixlore.dev>
References: <305426@nixpkgs.nixlore.dev> <305426.rc1623661906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305426#discussion_r1624818400
X-GitHub-Login: jhol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinxcontrib-moderncmakedomain/default.nix b/pkgs/development/python-modules/sphinxcontrib-moderncmakedomain/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    hatchling
> +    sphinx
> +  ];
> +
> +  pythonNamespaces = [ "sphinxcontrib" ];
> +
> +  meta = with lib; {
> +    description = "sphinxcontrib-moderncmakedomain is a Sphinx extension which renders CMake documentation.";

Done!
