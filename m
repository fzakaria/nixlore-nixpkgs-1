From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] weblate: init at 5.6.2, add module
Date: Wed, 24 Jul 2024 08:08:21 +0000
Message-ID: <325541.rc1689334938@nixpkgs.nixlore.dev>
In-Reply-To: <325541.patch.1bcf1661fc37@nixpkgs.nixlore.dev>
References: <325541@nixpkgs.nixlore.dev> <325541.patch.1bcf1661fc37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325541#discussion_r1689334938
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/translation-finder/default.nix b/pkgs/development/python-modules/translation-finder/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "translation-finder";
> +  version = "2.16";
> +
> +  src = fetchPypi {
> +    inherit pname version;

Following may be relevant here as well as other files: https://github.com/nix-community/nixpkgs-lint/issues/21
