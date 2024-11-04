From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.django-app-helper: init at 3.3.4
Date: Mon, 04 Nov 2024 10:58:04 +0000
Message-ID: <352837.rc1827548604@nixpkgs.nixlore.dev>
In-Reply-To: <352837.patch.ddbf22f69c3e@nixpkgs.nixlore.dev>
References: <352837@nixpkgs.nixlore.dev> <352837.patch.ddbf22f69c3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352837#discussion_r1827548604
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-filer/default.nix b/pkgs/development/python-modules/django-filer/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +  ];
> +
> +  checkPhase = ''
> +    ${python.interpreter} tests/settings.py
> +  '';
> +
> +  meta = {
> +    description = "A file management application for Django";

```suggestion
    description = "File management application for Django";
```
