From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django-weasyprint: init at 2.4.0
Date: Wed, 16 Jul 2025 11:37:10 +0000
Message-ID: <424011.rc2210116184@nixpkgs.nixlore.dev>
In-Reply-To: <424011.patch.108ae6a8725d@nixpkgs.nixlore.dev>
References: <424011@nixpkgs.nixlore.dev> <424011.patch.108ae6a8725d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424011#discussion_r2210116184
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-weasyprint/default.nix b/pkgs/development/python-modules/django-weasyprint/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +  dependencies = [
> +    django
> +    weasyprint
> +  ];
> +
> +  doCheck = true;
> +

```suggestion
```

Always true for python builds in nixpkgs.
