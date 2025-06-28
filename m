From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pretix: 2025.5.0 -> 2025.6.0
Date: Sat, 28 Jun 2025 01:05:15 +0000
Message-ID: <420653.c3014789998@nixpkgs.nixlore.dev>
In-Reply-To: <420653@nixpkgs.nixlore.dev>
References: <420653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420653#issuecomment-3014789998
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 420653`
Commit: `1fc698054ccf44bac4d15de2e48204ec5b456947`

---
### `x86_64-linux`

  :fast_forward: 4 packages marked as broken and skipped:

- baserow
- baserow.dist
- netbox_4_1
- netbox_4_2

  :white_check_mark: 84 packages built:

- authentik
- glitchtip
- lasuite-docs
- lasuite-docs.dist
- mailman-web (mailmanPackages.web)
- mailman-web.dist (mailmanPackages.web.dist)
- mailmanPackages.hyperkitty
- mailmanPackages.hyperkitty.dist
- netbox (netbox_4_3)
- peering-manager
- pretalx
- pretalx.dist
- pretalx.static
- pretix
- pretix.dist
- python312Packages.css-inline
- python312Packages.css-inline.dist
- python312Packages.django-q2
- python312Packages.django-q2.dist
- python312Packages.django-ratelimit
- python312Packages.django-ratelimit.dist
- python312Packages.django-redis
- python312Packages.django-redis.dist
- python312Packages.dockerflow
- python312Packages.dockerflow.dist
- python312Packages.great-tables
- python312Packages.great-tables.dist
- python312Packages.netbox-bgp
- python312Packages.netbox-bgp.dist
- python312Packages.netbox-documents
- python312Packages.netbox-documents.dist
- python312Packages.netbox-interface-synchronization
- python312Packages.netbox-interface-synchronization.dist
- python312Packages.netbox-plugin-prometheus-sd
- python312Packages.netbox-plugin-prometheus-sd.dist
- python312Packages.netbox-qrcode
- python312Packages.netbox-qrcode.dist
- python312Packages.netbox-reorder-rack
- python312Packages.netbox-reorder-rack.dist
- python312Packages.netbox-routing
- python312Packages.netbox-routing.dist
- python312Packages.python-redis-lock
- python312Packages.python-redis-lock.dist
- python313Packages.css-inline
- python313Packages.css-inline.dist
- python313Packages.django-q2
- python313Packages.django-q2.dist
- python313Packages.django-ratelimit
- python313Packages.django-ratelimit.dist
- python313Packages.django-redis
- python313Packages.django-redis.dist
- python313Packages.dockerflow
- python313Packages.dockerflow.dist
- python313Packages.great-tables
- python313Packages.great-tables.dist
- python313Packages.netbox-attachments
- python313Packages.netbox-attachments.dist
- python313Packages.netbox-bgp
- python313Packages.netbox-bgp.dist
- python313Packages.netbox-contract
- python313Packages.netbox-contract.dist
- python313Packages.netbox-documents
- python313Packages.netbox-documents.dist
- python313Packages.netbox-floorplan-plugin
- python313Packages.netbox-floorplan-plugin.dist
- python313Packages.netbox-interface-synchronization
- python313Packages.netbox-interface-synchronization.dist
- python313Packages.netbox-napalm-plugin
- python313Packages.netbox-napalm-plugin.dist
- python313Packages.netbox-plugin-prometheus-sd
- python313Packages.netbox-plugin-prometheus-sd.dist
- python313Packages.netbox-qrcode
- python313Packages.netbox-qrcode.dist
- python313Packages.netbox-reorder-rack
- python313Packages.netbox-reorder-rack.dist
- python313Packages.netbox-routing
- python313Packages.netbox-routing.dist
- python313Packages.netbox-topology-views
- python313Packages.netbox-topology-views.dist
- python313Packages.python-redis-lock
- python313Packages.python-redis-lock.dist
- weblate
- weblate.dist
- weblate.static

---
### `aarch64-linux`

  :fast_forward: 4 packages marked as broken and skipped:

- baserow
- baserow.dist
- netbox_4_1
- netbox_4_2

  :x: 1 package failed to build:

- authentik

  :white_check_mark: 83 packages built:

- glitchtip
- lasuite-docs
- lasuite-docs.dist
- mailman-web (mailmanPackages.web)
- mailman-web.dist (mailmanPackages.web.dist)
- mailmanPackages.hyperkitty
- mailmanPackages.hyperkitty.dist
- netbox (netbox_4_3)
- peering-manager
- pretalx
- pretalx.dist
- pretalx.static
- pretix
- pretix.dist
- python312Packages.css-inline
- python312Packages.css-inline.dist
- python312Packages.django-q2
- python312Packages.django-q2.dist
- python312Packages.django-ratelimit
- python312Packages.django-ratelimit.dist
- python312Packages.django-redis
- python312Packages.django-redis.dist
- python312Packages.dockerflow
- python312Packages.dockerflow.dist
- python312Packages.great-tables
- python312Packages.great-tables.dist
- python312Packages.netbox-bgp
- python312Packages.netbox-bgp.dist
- python312Packages.netbox-documents
- python312Packages.netbox-documents.dist
- python312Packages.netbox-interface-synchronization
- python312Packages.netbox-interface-synchronization.dist
- python312Packages.netbox-plugin-prometheus-sd
- python312Packages.netbox-plugin-prometheus-sd.dist
- python312Packages.netbox-qrcode
- python312Packages.netbox-qrcode.dist
- python312Packages.netbox-reorder-rack
- python312Packages.netbox-reorder-rack.dist
- python312Packages.netbox-routing
- python312Packages.netbox-routing.dist
- python312Packages.python-redis-lock
- python312Packages.python-redis-lock.dist
- python313Packages.css-inline
- python313Packages.css-inline.dist
- python313Packages.django-q2
- python313Packages.django-q2.dist
- python313Packages.django-ratelimit
- python313Packages.django-ratelimit.dist
- python313Packages.django-redis
- python313Packages.django-redis.dist
- python313Packages.dockerflow
- python313Packages.dockerflow.dist
- python313Packages.great-tables
- python313Packages.great-tables.dist
- python313Packages.netbox-attachments
- python313Packages.netbox-attachments.dist
- python313Packages.netbox-bgp
- python313Packages.netbox-bgp.dist
- python313Packages.netbox-contract
- python313Packages.netbox-contract.dist
- python313Packages.netbox-documents
- python313Packages.netbox-documents.dist
- python313Packages.netbox-floorplan-plugin
- python313Packages.netbox-floorplan-plugin.dist
- python313Packages.netbox-interface-synchronization
- python313Packages.netbox-interface-synchronization.dist
- python313Packages.netbox-napalm-plugin
- python313Packages.netbox-napalm-plugin.dist
- python313Packages.netbox-plugin-prometheus-sd
- python313Packages.netbox-plugin-prometheus-sd.dist
- python313Packages.netbox-qrcode
- python313Packages.netbox-qrcode.dist
- python313Packages.netbox-reorder-rack
- python313Packages.netbox-reorder-rack.dist
- python313Packages.netbox-routing
- python313Packages.netbox-routing.dist
- python313Packages.netbox-topology-views
- python313Packages.netbox-topology-views.dist
- python313Packages.python-redis-lock
- python313Packages.python-redis-lock.dist
- weblate
- weblate.dist
- weblate.static
