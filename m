From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add linkding package and module
Date: Sun, 27 Oct 2024 09:49:55 +0000
Message-ID: <289760.rc1818026031@nixpkgs.nixlore.dev>
In-Reply-To: <289760.patch.0d10ec32f2f1@nixpkgs.nixlore.dev>
References: <289760@nixpkgs.nixlore.dev> <289760.patch.0d10ec32f2f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289760#discussion_r1818026031
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-sass-processor/default.nix b/pkgs/development/python-modules/django-sass-processor/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    pytest-django
> +    jinja2
> +    django-compressor
> +  ];
> +
> +  meta = with lib; {
> +    description = "SASS processor to compile SCSS files into *.css, while rendering, or offline. ";
> +    homepage = "https://github.com/jrief/django-sass-processor/tree/master";

```suggestion
    homepage = "https://github.com/jrief/django-sass-processor";
```
