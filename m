From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] python313Packages.django_5: 5.1.6 -> 5.1.7
Date: Sat, 08 Mar 2025 12:07:38 +0000
Message-ID: <388180.c2708234701@nixpkgs.nixlore.dev>
In-Reply-To: <388180@nixpkgs.nixlore.dev>
References: <388180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388180#issuecomment-2708234701
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 388180`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- netbox_4_0

  :x: 10 packages failed to build:

- python311Packages.netbox-floorplan-plugin
- python311Packages.netbox-floorplan-plugin.dist
- python311Packages.netbox-napalm-plugin
- python311Packages.netbox-napalm-plugin.dist
- python311Packages.netbox-plugin-prometheus-sd
- python311Packages.netbox-plugin-prometheus-sd.dist
- python311Packages.netbox-qrcode
- python311Packages.netbox-qrcode.dist
- python311Packages.netbox-topology-views
- python311Packages.netbox-topology-views.dist

  :white_check_mark: 39 packages built:

- healthchecks
- netbox (netbox_4_1)
- paperless-ngx
- pretalx
- pretalx.dist
- pretalx.static
- python311Packages.django_5
- python311Packages.django_5.dist
- python311Packages.netbox-bgp
- python311Packages.netbox-bgp.dist
- python311Packages.netbox-documents
- python311Packages.netbox-documents.dist
- python311Packages.netbox-interface-synchronization
- python311Packages.netbox-interface-synchronization.dist
- python311Packages.netbox-reorder-rack
- python311Packages.netbox-reorder-rack.dist
- python312Packages.django_5
- python312Packages.django_5.dist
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
- weblate
- weblate.dist
- weblate.static
