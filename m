From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.mkdocs-drawio-exporter: fix after migration to poetry
Date: Fri, 09 Aug 2024 13:19:23 +0000
Message-ID: <333395.rc1711452326@nixpkgs.nixlore.dev>
In-Reply-To: <333395.rc1711333726@nixpkgs.nixlore.dev>
References: <333395@nixpkgs.nixlore.dev> <333395.rc1711333726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333395#discussion_r1711452326
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mkdocs-drawio-exporter/default.nix b/pkgs/development/python-modules/mkdocs-drawio-exporter/default.nix
> @@ -5,26 +5,33 @@
> [...]
> -    inherit pname version;
> +    pname = "mkdocs_drawio_exporter";
> +    inherit version;
>      hash = "sha256-x8X8hvN/tL8C6VhgMCEHDh2hILjBoyLgQfsFD1+qXgo=";
>    };
>  
>    propagatedBuildInputs = [
> +    poetry-core

Dependencies is the new lingo that matches build-system, so feel free to update that.
