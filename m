From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] paperless-ngx: 2.14.7 -> 2.15.1
Date: Fri, 11 Apr 2025 13:14:47 +0000
Message-ID: <397828.c2796889347@nixpkgs.nixlore.dev>
In-Reply-To: <397828@nixpkgs.nixlore.dev>
References: <397828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397828#issuecomment-2796889347
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 397828`

---
### `x86_64-linux`

  :fast_forward: 9 packages marked as broken and skipped:

- baserow
- baserow.dist
- froide
- froide-govplan
- froide-govplan.dist
- froide.dist
- netbox_3_7
- python312Packages.froide
- python312Packages.froide.dist

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 1 package failed to build:

- tandoor-recipes

  :white_check_mark: 76 packages built:

- authentik
- glitchtip
- healthchecks
- netbox (netbox_4_2)
- netbox_4_1
- paperless-ngx
- paperless-ngx.dist
- peering-manager
- pretalx
- pretalx.dist
- pretalx.static
- python312Packages.channels-redis
- python312Packages.channels-redis.dist
- python312Packages.drf-spectacular
- python312Packages.drf-spectacular-sidecar
- python312Packages.drf-spectacular-sidecar.dist
- python312Packages.drf-spectacular.dist
- python312Packages.drf-standardized-errors
- python312Packages.drf-standardized-errors.dist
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
- python312Packages.whitenoise
- python312Packages.whitenoise.dist
- python312Packages.whoosh-reloaded
- python312Packages.whoosh-reloaded.dist
- python313Packages.channels-redis
- python313Packages.channels-redis.dist
- python313Packages.drf-spectacular
- python313Packages.drf-spectacular-sidecar
- python313Packages.drf-spectacular-sidecar.dist
- python313Packages.drf-spectacular.dist
- python313Packages.drf-standardized-errors
- python313Packages.drf-standardized-errors.dist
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
- python313Packages.whitenoise
- python313Packages.whitenoise.dist
- python313Packages.whoosh-reloaded
- python313Packages.whoosh-reloaded.dist
- weblate
- weblate.dist
- weblate.static

---

tandoor-recipes has been fixed in the latest commits I pushed.
