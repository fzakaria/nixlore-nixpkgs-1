From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cypari: init at 2.5.5
Date: Wed, 28 May 2025 18:10:24 +0000
Message-ID: <411812.rc2112481603@nixpkgs.nixlore.dev>
In-Reply-To: <411812.patch.f92ec9fd150f@nixpkgs.nixlore.dev>
References: <411812@nixpkgs.nixlore.dev> <411812.patch.f92ec9fd150f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411812#discussion_r2112481603
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cypari/default.nix b/pkgs/development/python-modules/cypari/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +    perl
> +    texliveBasic
> +  ];
> +
> +  pythonImportsCheck = [ "cypari" ];
> +
> +  meta = {
> +    description = "Sage's PARI extension, modified to stand alone.";

```suggestion
    description = "Sage's PARI extension, modified to stand alone";
```
https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes
