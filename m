From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python311Packages.{flufl-lock,flufl-i18n}: rename from flufl_lock,flufl_i18n
Date: Sun, 04 Feb 2024 11:31:03 +0000
Message-ID: <285868.rc1477288289@nixpkgs.nixlore.dev>
In-Reply-To: <285868.rc1477136855@nixpkgs.nixlore.dev>
References: <285868@nixpkgs.nixlore.dev> <285868.rc1477136855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285868#discussion_r1477288289
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flufl/bounce.nix b/pkgs/development/python-modules/flufl/bounce.nix
> @@ -1,14 +1,49 @@
> [...]
> +
> +  pythonImportsCheck = [
> +    "flufl.bounce"
> +  ];
> +
> +  pythonNamespaces = [
> +    "flufl"
> +  ];

That is the style we use throughout python-modules.
