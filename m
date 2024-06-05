From: "Andy3153" <Andy3153@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hunspellDicts.ro-ro: init at 3.3.10
Date: Wed, 05 Jun 2024 11:55:14 +0000
Message-ID: <313374.rc1627614956@nixpkgs.nixlore.dev>
In-Reply-To: <313374.rc1621389251@nixpkgs.nixlore.dev>
References: <313374@nixpkgs.nixlore.dev> <313374.rc1621389251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313374#discussion_r1627614956
X-GitHub-Login: Andy3153
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/hunspell/dictionaries.nix b/pkgs/development/libraries/hunspell/dictionaries.nix
> @@ -967,4 +967,33 @@ rec {
> [...]
> +    dictFileName = "ro_RO";
> +    fileName = "${dictFileName}.${version}.zip";
> +    shortDescription = "Romanian (Romania)";
> +    readmeFile = "README";
> +
> +    src = fetchurl {
> +      url = "https://downloads.sourceforge.net/rospell/${fileName}";
> +      sha256 = "7f128d64ea06c9e6711c30b118c0afeefb014d8f33c92daccdf455aba2d04519";

Currently having trouble with the SRI hash. How do I generate one more exactly? Just replacing the hash in there with what I get from `sha256sum` does not work.
