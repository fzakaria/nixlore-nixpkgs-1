From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python313Packages.django-allauth: 0.61.1 -> 65.3.1
Date: Sat, 18 Jan 2025 01:16:46 +0000
Message-ID: <374674.c2599446173@nixpkgs.nixlore.dev>
In-Reply-To: <374674@nixpkgs.nixlore.dev>
References: <374674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374674#issuecomment-2599446173
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- weblate was fixed with #369307
- python313Packages.netbox-interface-synchronization is being fixed with an extra commit.
- paperless-ngx was a fluke

---

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 374674`

---
### `x86_64-linux`

  :fast_forward: 12 packages marked as broken and skipped:

- baserow
- baserow.dist
- froide
- froide.dist
- netbox_3_7
- netbox_4_0
- python312Packages.django-mailman3
- python312Packages.django-mailman3.dist
- python312Packages.froide
- python312Packages.froide.dist
- python313Packages.django-mailman3
- python313Packages.django-mailman3.dist

  :x: 6 packages failed to build:

- paperless-ngx
- python313Packages.netbox-interface-synchronization
- python313Packages.netbox-interface-synchronization.dist
- weblate
- weblate.dist
- weblate.static

  :white_check_mark: 50 packages built:

- authentik
- mailman-web
- mailman-web.dist
- netbox (netbox_4_1)
- peering-manager
- python312Packages.dj-rest-auth
- python312Packages.dj-rest-auth.dist
- python312Packages.django-allauth
- python312Packages.django-allauth-2fa
- python312Packages.django-allauth-2fa.dist
- python312Packages.django-allauth.dist
- python312Packages.drf-spectacular
- python312Packages.drf-spectacular.dist
- python312Packages.netbox-bgp
- python312Packages.netbox-bgp.dist
- python312Packages.netbox-documents
- python312Packages.netbox-documents.dist
- python312Packages.netbox-floorplan-plugin
- python312Packages.netbox-floorplan-plugin.dist
- python312Packages.netbox-interface-synchronization
- python312Packages.netbox-interface-synchronization.dist
- python312Packages.netbox-napalm-plugin
- python312Packages.netbox-napalm-plugin.dist
- python312Packages.netbox-plugin-prometheus-sd
- python312Packages.netbox-plugin-prometheus-sd.dist
- python312Packages.netbox-qrcode
- python312Packages.netbox-qrcode.dist
- python312Packages.netbox-reorder-rack
- python312Packages.netbox-reorder-rack.dist
- python312Packages.netbox-topology-views
- python312Packages.netbox-topology-views.dist
- python313Packages.dj-rest-auth
- python313Packages.dj-rest-auth.dist
- python313Packages.django-allauth
- python313Packages.django-allauth-2fa
- python313Packages.django-allauth-2fa.dist
- python313Packages.django-allauth.dist
- python313Packages.drf-spectacular
- python313Packages.drf-spectacular.dist
- python313Packages.netbox-bgp
- python313Packages.netbox-bgp.dist
- python313Packages.netbox-documents
- python313Packages.netbox-documents.dist
- python313Packages.netbox-plugin-prometheus-sd
- python313Packages.netbox-plugin-prometheus-sd.dist
- python313Packages.netbox-qrcode
- python313Packages.netbox-qrcode.dist
- python313Packages.netbox-reorder-rack
- python313Packages.netbox-reorder-rack.dist
- tandoor-recipes
