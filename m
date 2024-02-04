From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python311Packages.{flufl-lock,flufl-i18n}: rename from flufl_lock,flufl_i18n
Date: Sun, 04 Feb 2024 10:41:49 +0000
Message-ID: <285868.rc1477267704@nixpkgs.nixlore.dev>
In-Reply-To: <285868.rc1477136855@nixpkgs.nixlore.dev>
References: <285868@nixpkgs.nixlore.dev> <285868.rc1477136855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285868#discussion_r1477267704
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

I'm not talking about the new attributes, but about the lists that previously took three lines each now being spread over four.
