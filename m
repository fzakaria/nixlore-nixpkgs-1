From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python313Packages.django: 4.2.x -> 5.2.x (bugfixes)
Date: Sat, 17 May 2025 00:47:14 +0000
Message-ID: <396590.c2887900639@nixpkgs.nixlore.dev>
In-Reply-To: <396590@nixpkgs.nixlore.dev>
References: <396590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396590#issuecomment-2887900639
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 396590`

---
### `x86_64-linux`

  :fast_forward: 5 packages marked as broken and skipped:

- netbox_4_1
- python312Packages.django-sites
- python312Packages.django-sites.dist
- python313Packages.django-sites
- python313Packages.django-sites.dist

  :x: 13 packages failed to build:

- glitchtip
- paperless-ngx
- paperless-ngx.dist
- pretalx
- pretalx.dist
- pretalx.static
- python312Packages.django-scheduler
- python312Packages.django-scheduler.dist
- python313Packages.django-scheduler
- python313Packages.django-scheduler.dist
- weblate
- weblate.dist
- weblate.static

  :white_check_mark: 86 packages built:

- healthchecks
- netbox (netbox_4_2)
- pretix
- pretix.dist
- python312Packages.django-apscheduler
- python312Packages.django-apscheduler.dist
- python312Packages.django-bootstrap5
- python312Packages.django-bootstrap5.dist
- python312Packages.django-cryptography
- python312Packages.django-cryptography.dist
- python312Packages.django-currentuser
- python312Packages.django-currentuser.dist
- python312Packages.django-jinja
- python312Packages.django-jinja.dist
- python312Packages.django-pattern-library
- python312Packages.django-pattern-library.dist
- python312Packages.django-payments
- python312Packages.django-payments.dist
- python312Packages.django-phonenumber-field
- python312Packages.django-phonenumber-field.dist
- python312Packages.django-two-factor-auth
- python312Packages.django-two-factor-auth.dist
- python312Packages.django_5
- python312Packages.django_5.dist
- python312Packages.drf-extra-fields
- python312Packages.drf-extra-fields.dist
- python312Packages.netbox-attachments
- python312Packages.netbox-attachments.dist
- python312Packages.netbox-bgp
- python312Packages.netbox-bgp.dist
- python312Packages.netbox-contract
- python312Packages.netbox-contract.dist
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
- python312Packages.netbox-routing
- python312Packages.netbox-routing.dist
- python312Packages.netbox-topology-views
- python312Packages.netbox-topology-views.dist
- python313Packages.django-apscheduler
- python313Packages.django-apscheduler.dist
- python313Packages.django-bootstrap5
- python313Packages.django-bootstrap5.dist
- python313Packages.django-cryptography
- python313Packages.django-cryptography.dist
- python313Packages.django-currentuser
- python313Packages.django-currentuser.dist
- python313Packages.django-jinja
- python313Packages.django-jinja.dist
- python313Packages.django-pattern-library
- python313Packages.django-pattern-library.dist
- python313Packages.django-payments
- python313Packages.django-payments.dist
- python313Packages.django-phonenumber-field
- python313Packages.django-phonenumber-field.dist
- python313Packages.django-two-factor-auth
- python313Packages.django-two-factor-auth.dist
- python313Packages.django_5
- python313Packages.django_5.dist
- python313Packages.drf-extra-fields
- python313Packages.drf-extra-fields.dist
- python313Packages.netbox-bgp
- python313Packages.netbox-bgp.dist
- python313Packages.netbox-documents
- python313Packages.netbox-documents.dist
- python313Packages.netbox-interface-synchronization
- python313Packages.netbox-interface-synchronization.dist
- python313Packages.netbox-plugin-prometheus-sd
- python313Packages.netbox-plugin-prometheus-sd.dist
- python313Packages.netbox-qrcode
- python313Packages.netbox-qrcode.dist
- python313Packages.netbox-reorder-rack
- python313Packages.netbox-reorder-rack.dist
- python313Packages.netbox-routing
- python313Packages.netbox-routing.dist
