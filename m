From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.python3-saml: disable failing tests
Date: Sat, 13 Jan 2024 13:34:42 +0000
Message-ID: <280707.c1890460741@nixpkgs.nixlore.dev>
In-Reply-To: <280707@nixpkgs.nixlore.dev>
References: <280707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280707#issuecomment-1890460741
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 280707` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  13 packages failed to build:

- baserow
- baserow.dist
- mailman-web
- mailman-web.dist
- netbox (netbox_3_6)
- peering-manager
- python311Packages.dj-rest-auth
- python311Packages.dj-rest-auth.dist
- python311Packages.django-mailman3
- python311Packages.django-mailman3.dist
- python311Packages.drf-spectacular
- python311Packages.drf-spectacular.dist
- tandoor-recipes

  15 packages built:

- powerdns-admin
- python311Packages.django-allauth
- python311Packages.django-allauth-2fa
- python311Packages.django-allauth-2fa.dist
- python311Packages.django-allauth.dist
- python311Packages.python3-saml
- python311Packages.python3-saml.dist
- python311Packages.social-auth-app-django
- python311Packages.social-auth-app-django.dist
- python311Packages.social-auth-core
- python311Packages.social-auth-core.dist
- python312Packages.python3-saml
- python312Packages.python3-saml.dist
- python312Packages.social-auth-core
- python312Packages.social-auth-core.dist
