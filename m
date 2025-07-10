From: "faukah" <faukah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django-weasyprint: init at 2.4.0
Date: Thu, 10 Jul 2025 16:59:19 +0000
Message-ID: <424011.rc2198251789@nixpkgs.nixlore.dev>
In-Reply-To: <424011.patch.108ae6a8725d@nixpkgs.nixlore.dev>
References: <424011@nixpkgs.nixlore.dev> <424011.patch.108ae6a8725d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424011#discussion_r2198251789
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-weasyprint/default.nix b/pkgs/development/python-modules/django-weasyprint/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +  ];
> +
> +  pythonImportsCheck = [ "django_weasyprint" ];
> +
> +  meta = {
> +    description = "A Django class-based view generating PDF resposes using WeasyPrint ";

```suggestion
    description = "A Django class-based view generating PDF resposes using WeasyPrint";
```
