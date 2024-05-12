From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add beanhub-cli and deps
Date: Sun, 12 May 2024 17:46:46 +0000
Message-ID: <310655.rc1597682467@nixpkgs.nixlore.dev>
In-Reply-To: <310655.patch.9ec842fbf440@nixpkgs.nixlore.dev>
References: <310655@nixpkgs.nixlore.dev> <310655.patch.9ec842fbf440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310655#discussion_r1597682467
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/beanhub-import/default.nix b/pkgs/development/python-modules/beanhub-import/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +  ];
> +
> +  pythonImportsCheck = [
> +    "beanhub_import"
> +  ];
> +
> +  meta = with lib; {
> +    description = "Beanhub-import is a simple, declarative, smart, and easy-to-use library for importing extracted transactions from beanhub-extract. It generates Beancount transactions based on predefined rules.";

Nit: this description is a bit long IMO.
