From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.whool: init at 1.0.1
Date: Wed, 24 Jul 2024 08:57:53 +0000
Message-ID: <327887.rc1689406400@nixpkgs.nixlore.dev>
In-Reply-To: <327887.patch.d7b8d5f1ed80@nixpkgs.nixlore.dev>
References: <327887@nixpkgs.nixlore.dev> <327887.patch.d7b8d5f1ed80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327887#discussion_r1689406400
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/whool/default.nix b/pkgs/development/python-modules/whool/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +  ];
> +
> +  setupHook = ./setup-hook.sh;
> +
> +  meta = with lib; {
> +    description = "Standards-compliant Python build backend to package Odoo addons";
> +    homepage = "https://github.com/acsone/whool";
> +    changelog = "https://github.com/acsone/whool/blob/${version}/CHANGELOG.md";

```suggestion
    homepage = "https://github.com/sbidoul/whool";
    changelog = "https://github.com/sbidoul/whool/blob/${version}/CHANGELOG.md";
```

This page doesn't exist
