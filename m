From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python311Packages.{flufl-lock,flufl-i18n}: rename from flufl_lock,flufl_i18n
Date: Sat, 03 Feb 2024 22:55:52 +0000
Message-ID: <285868.rc1477136855@nixpkgs.nixlore.dev>
In-Reply-To: <285868.patch.000963e7e401@nixpkgs.nixlore.dev>
References: <285868@nixpkgs.nixlore.dev> <285868.patch.000963e7e401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285868#discussion_r1477136855
X-GitHub-Login: alyssais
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

Renames seem fine to me, but I think all these extra lines are a net negative to readability.  It wasn't very information dense before, but now the whole very short package definition doesn't even fit in a screenful for me.
