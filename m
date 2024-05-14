From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django-allauth: compile `.mo` files
Date: Tue, 14 May 2024 21:54:18 +0000
Message-ID: <306553.c2111200627@nixpkgs.nixlore.dev>
In-Reply-To: <306553@nixpkgs.nixlore.dev>
References: <306553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306553#issuecomment-2111200627
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 306553` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- netbox_3_6

  2 packages failed to build:

- baserow
- baserow.dist

  27 packages built:

- authentik
- mailman-web
- mailman-web.dist
- netbox (netbox_3_7)
- paperless-ngx
- peering-manager
- python311Packages.dj-rest-auth
- python311Packages.dj-rest-auth.dist
- python311Packages.django-allauth
- python311Packages.django-allauth-2fa
- python311Packages.django-allauth-2fa.dist
- python311Packages.django-allauth.dist
- python311Packages.django-mailman3
- python311Packages.django-mailman3.dist
- python311Packages.drf-spectacular
- python311Packages.drf-spectacular.dist
- python312Packages.dj-rest-auth
- python312Packages.dj-rest-auth.dist
- python312Packages.django-allauth
- python312Packages.django-allauth-2fa
- python312Packages.django-allauth-2fa.dist
- python312Packages.django-allauth.dist
- python312Packages.django-mailman3
- python312Packages.django-mailman3.dist
- python312Packages.drf-spectacular
- python312Packages.drf-spectacular.dist
- tandoor-recipes

failure matches hydra. I diffed before and after verifying the ,mo files are the only addition. LGTM, thanks
