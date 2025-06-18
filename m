From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.dtschema: 2024.02 -> 2025.06.1, nix-update-script, add myself to maintainer
Date: Wed, 18 Jun 2025 10:58:40 +0000
Message-ID: <417747.rc2154307644@nixpkgs.nixlore.dev>
In-Reply-To: <417747.patch.8c699dcfb2fe@nixpkgs.nixlore.dev>
References: <417747@nixpkgs.nixlore.dev> <417747.patch.8c699dcfb2fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417747#discussion_r2154307644
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dtschema/default.nix b/pkgs/development/python-modules/dtschema/default.nix
> @@ -22,7 +23,7 @@ buildPythonPackage rec {
>      owner = "devicetree-org";
>      repo = "dt-schema";
>      tag = "v${version}";
> -    sha256 = "sha256-UJU8b9BzuuUSHRjnA6hOd1bMPNOlk4LNtrQV5aZmGhI=";
> +    sha256 = "sha256-OWpMBXwEX7QHA7ahM6m1NN/aY17lA0pANPaekJjRv1c=";

```suggestion
    hash = "sha256-OWpMBXwEX7QHA7ahM6m1NN/aY17lA0pANPaekJjRv1c=";
```
