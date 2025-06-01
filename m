From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.modularcalculator: init at 1.5.0
Date: Sun, 01 Jun 2025 15:10:07 +0000
Message-ID: <412879.rc2119244915@nixpkgs.nixlore.dev>
In-Reply-To: <412879.patch.b231dda38dec@nixpkgs.nixlore.dev>
References: <412879@nixpkgs.nixlore.dev> <412879.patch.b231dda38dec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412879#discussion_r2119244915
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/modularcalculator/default.nix b/pkgs/development/python-modules/modularcalculator/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    scipy
> +  ];
> +
> +  dependencies = [ strct ];
> +
> +  meta = {
> +    description = "Powerful modular calculator engine";
> +    homepage = "https://github.com/JordanL2/ModularCalculatorInterface";

```suggestion
    homepage = "https://github.com/JordanL2/ModularCalculator";
```
