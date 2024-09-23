From: "ajaxbits" <ajaxbits@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.confusable-homoglyphs: init at 3.3.1
Date: Mon, 23 Sep 2024 15:19:38 +0000
Message-ID: <343821.rc1771661658@nixpkgs.nixlore.dev>
In-Reply-To: <343821.rc1770769335@nixpkgs.nixlore.dev>
References: <343821@nixpkgs.nixlore.dev> <343821.rc1770769335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343821#discussion_r1771661658
X-GitHub-Login: ajaxbits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/confusable-homoglyphs/default.nix b/pkgs/development/python-modules/confusable-homoglyphs/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +}:
> +
> +let
> +  kebabToSnake = str: builtins.replaceStrings [ "-" ] [ "_" ] str;
> +in
> +buildPythonPackage rec {
> +  pname = "confusable-homoglyphs";
> +  version = "3.3.1";

thanks!
