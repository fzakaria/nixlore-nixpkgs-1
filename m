From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.django-admin-sortable2: 2.2.1 -> 2.2.2
Date: Thu, 08 Aug 2024 16:13:04 +0000
Message-ID: <333248.rc1709853429@nixpkgs.nixlore.dev>
In-Reply-To: <333248.patch.152b0f10beaa@nixpkgs.nixlore.dev>
References: <333248@nixpkgs.nixlore.dev> <333248.patch.152b0f10beaa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333248#discussion_r1709853429
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-admin-sortable2/default.nix b/pkgs/development/python-modules/django-admin-sortable2/default.nix
> @@ -8,15 +8,15 @@
> [...]
>    src = fetchPypi {
>      pname = "django_admin_sortable2";
>      inherit version;
> -    hash = "sha256-MKlSf5P8YbeixZVNtX2EKJMeN/Riw7RssQEFPcX1F1E=";
> +    hash = "sha256-/GtirB5fTJUAF0LVaKLBzjcbr+nXnYCfxVd5+6lV5Jg=";
>    };
>  
>    propagatedBuildInputs = [ django_4 ];

```suggestion
  dependencies = [ django ];
```
