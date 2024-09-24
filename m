From: "ajaxbits" <ajaxbits@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.confusable-homoglyphs: init at 3.3.1
Date: Tue, 24 Sep 2024 15:07:30 +0000
Message-ID: <343821.rc1773556609@nixpkgs.nixlore.dev>
In-Reply-To: <343821.rc1772431592@nixpkgs.nixlore.dev>
References: <343821@nixpkgs.nixlore.dev> <343821.rc1772431592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343821#discussion_r1773556609
X-GitHub-Login: ajaxbits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/confusable-homoglyphs/default.nix b/pkgs/development/python-modules/confusable-homoglyphs/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +}:
> +
> +let
> +  name = "confusable-homoglyphs";
> +  snakeName = builtins.replaceStrings [ "-" ] [ "_" ] name;
> +in
> +buildPythonPackage rec {
> +  pname = name;

addressed
