From: "xanderio" <xanderio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] netbox: 3.7.8 -> 4.1.3
Date: Fri, 02 Aug 2024 12:10:16 +0000
Message-ID: <331750.c2265219765@nixpkgs.nixlore.dev>
In-Reply-To: <331750@nixpkgs.nixlore.dev>
References: <331750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331750#issuecomment-2265219765
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 331750` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package blacklisted:

- nixos-install-tools

  5 packages failed to build:

- netbox
- python311Packages.netbox-reorder-rack
- python311Packages.netbox-reorder-rack.dist
- python312Packages.netbox-reorder-rack
- python312Packages.netbox-reorder-rack.dist

  16 packages built:

- python311Packages.django-choices-field
- python311Packages.django-choices-field.dist
- python311Packages.django-htmx
- python311Packages.django-htmx.dist
- python311Packages.django-mptt
- python311Packages.django-mptt.dist
- python311Packages.strawberry-django
- python311Packages.strawberry-django.dist
- python312Packages.django-choices-field
- python312Packages.django-choices-field.dist
- python312Packages.django-htmx
- python312Packages.django-htmx.dist
- python312Packages.django-mptt
- python312Packages.django-mptt.dist
- python312Packages.strawberry-django
- python312Packages.strawberry-django.dist
