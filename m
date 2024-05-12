From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add beanhub-cli and deps
Date: Sun, 12 May 2024 17:41:38 +0000
Message-ID: <310655.rc1597681730@nixpkgs.nixlore.dev>
In-Reply-To: <310655.patch.34225aa06941@nixpkgs.nixlore.dev>
References: <310655@nixpkgs.nixlore.dev> <310655.patch.34225aa06941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310655#discussion_r1597681730
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -1461,6 +1461,14 @@ self: super: with self; {
> [...]
> +  beanhub-extract = callPackage ../development/python-modules/beanhub-extract { };
> +
> +  beanhub-import = callPackage ../development/python-modules/beanhub-import { };
> +
> +  beanhub-forms = callPackage ../development/python-modules/beanhub-forms { };
> +
> +  beanhub-cli = callPackage ../development/python-modules/beanhub-cli { };
> +

Please sort these.
