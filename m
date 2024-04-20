From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.adzero.vscode-sievehighlight: init 1.0.6
Date: Sat, 20 Apr 2024 18:55:28 +0000
Message-ID: <305535.rc1573371645@nixpkgs.nixlore.dev>
In-Reply-To: <305535.rc1573371565@nixpkgs.nixlore.dev>
References: <305535@nixpkgs.nixlore.dev> <305535.rc1573371565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305535#discussion_r1573371645
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
> @@ -142,6 +142,22 @@ let
> [...]
> +          name = "vscode-sievehighlight";
> +          publisher = "adzero";
> +          version = "1.0.6";
> +          hash = "sha256-8Ompv792eI2kIH+5+KPL9jAf88xsMGQewHEQwi8BhoQ=";
> +        };
> +        meta = {
> +          changelog = "https://marketplace.visualstudio.com/items/adzero.vscode-sievehighlight/changelog";
> +          description = " Syntax highlight support for Sieve mail filtering language.";

Optional: Consider adding yourself as maintainer to be notified on updates.
