From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pretix: 2024.7.1 -> 2024.8.0
Date: Thu, 29 Aug 2024 13:38:59 +0000
Message-ID: <338156.c2317689045@nixpkgs.nixlore.dev>
In-Reply-To: <338156@nixpkgs.nixlore.dev>
References: <338156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338156#issuecomment-2317689045
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 338156` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  16 packages failed to build:

- python311Packages.wagtail
- python311Packages.wagtail-factories
- python311Packages.wagtail-factories.dist
- python311Packages.wagtail-localize
- python311Packages.wagtail-localize.dist
- python311Packages.wagtail-modeladmin
- python311Packages.wagtail-modeladmin.dist
- python311Packages.wagtail.dist
- python312Packages.wagtail
- python312Packages.wagtail-factories
- python312Packages.wagtail-factories.dist
- python312Packages.wagtail-localize
- python312Packages.wagtail-localize.dist
- python312Packages.wagtail-modeladmin
- python312Packages.wagtail-modeladmin.dist
- python312Packages.wagtail.dist

  36 packages built:

- authentik
- netbox (netbox_3_7)
- paperless-ngx
- peering-manager
- pretalx
- pretalx.dist
- pretalx.static
- pretix
- pretix.dist
- python311Packages.django-countries
- python311Packages.django-countries.dist
- python311Packages.django-filter
- python311Packages.django-filter.dist
- python311Packages.django-graphiql-debug-toolbar
- python311Packages.django-graphiql-debug-toolbar.dist
- python311Packages.drf-spectacular
- python311Packages.drf-spectacular.dist
- python311Packages.graphene-django
- python311Packages.graphene-django.dist
- python311Packages.netbox-reorder-rack
- python311Packages.netbox-reorder-rack.dist
- python312Packages.django-countries
- python312Packages.django-countries.dist
- python312Packages.django-filter
- python312Packages.django-filter.dist
- python312Packages.django-graphiql-debug-toolbar
- python312Packages.django-graphiql-debug-toolbar.dist
- python312Packages.drf-spectacular
- python312Packages.drf-spectacular.dist
- python312Packages.graphene-django
- python312Packages.graphene-django.dist
- python312Packages.netbox-reorder-rack
- python312Packages.netbox-reorder-rack.dist
- weblate
- weblate.dist
- weblate.static
