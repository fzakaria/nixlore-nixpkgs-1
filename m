From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.lapo.asn1js: init at 0.1.4
Date: Sun, 16 Jun 2024 18:01:43 +0000
Message-ID: <319795.rc1641938019@nixpkgs.nixlore.dev>
In-Reply-To: <319795.rc1641873285@nixpkgs.nixlore.dev>
References: <319795@nixpkgs.nixlore.dev> <319795.rc1641873285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319795#discussion_r1641938019
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
> @@ -2576,6 +2576,21 @@ let
> [...]
> +          hash = "sha256-utbIKlwNHnJZj/51f8hEDmUA/A26De/gY73iT4tXKRU=";
> +        };
> +        meta = {
> +          description = "Decode ASN.1 content inside VSCode";
> +          downloadPage = "https://marketplace.visualstudio.com/items?itemName=lapo.asn1js";
> +          homepage = "https://github.com/lapo-luchini/vscode-asn1js";
> +          license = lib.licenses.isc;
> +        };

> Does not seem to be documented as requirement in the extensions README.

Not all meta fields are documented there. Will open a PR adding it then.
Listing yourself as a maintainer is optional.
