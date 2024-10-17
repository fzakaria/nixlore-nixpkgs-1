From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hunspellDicts.id_ID: init at 24.8.0.2
Date: Thu, 17 Oct 2024 13:51:57 +0000
Message-ID: <331917.rc1804830646@nixpkgs.nixlore.dev>
In-Reply-To: <331917.patch.0ae7f47d5de0@nixpkgs.nixlore.dev>
References: <331917@nixpkgs.nixlore.dev> <331917.patch.0ae7f47d5de0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331917#discussion_r1804830646
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/hunspell/dictionaries.nix b/pkgs/development/libraries/hunspell/dictionaries.nix
> @@ -846,6 +846,31 @@ rec {
> [...]
> +      owner = "LibreOffice";
> +      repo = "dictionaries";
> +      rev = "libreoffice-${version}";
> +      sha256 = "sha256-3CvjgNjsrm4obATK6LmtYob8i2ngTbwP6FB4HlJMPCE=";
> +    };
> +    buildPhase = ''
> +      cp -a id/* .
> +    '';

```suggestion
```
Not needed when setting `sourceRoot`
