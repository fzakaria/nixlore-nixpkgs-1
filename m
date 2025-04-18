From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.rq: fix tests
Date: Fri, 18 Apr 2025 08:38:50 +0000
Message-ID: <399614.c2814932825@nixpkgs.nixlore.dev>
In-Reply-To: <399614@nixpkgs.nixlore.dev>
References: <399614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399614#issuecomment-2814932825
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 399614`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- netbox_3_7

  :x: 4 packages failed to build:

- python312Packages.wagtail-localize
- python312Packages.wagtail-localize.dist
- python313Packages.wagtail-localize
- python313Packages.wagtail-localize.dist

  :white_check_mark: 53 packages built:

- litellm
- litellm.dist
- netbox (netbox_4_2)
- netbox_4_1
- peering-manager
- python312Packages.django-rq
- python312Packages.django-rq.dist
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
- python312Packages.rq
- python312Packages.rq.dist
- python313Packages.django-rq
- python313Packages.django-rq.dist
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
- python313Packages.rq
- python313Packages.rq.dist
- recon-ng
- recon-ng.dist

---
### `aarch64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- netbox_3_7

  :x: 4 packages failed to build:

- python312Packages.wagtail-localize
- python312Packages.wagtail-localize.dist
- python313Packages.wagtail-localize
- python313Packages.wagtail-localize.dist

  :white_check_mark: 53 packages built:

- litellm
- litellm.dist
- netbox (netbox_4_2)
- netbox_4_1
- peering-manager
- python312Packages.django-rq
- python312Packages.django-rq.dist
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
- python312Packages.rq
- python312Packages.rq.dist
- python313Packages.django-rq
- python313Packages.django-rq.dist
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
- python313Packages.rq
- python313Packages.rq.dist
- recon-ng
- recon-ng.dist

---
### `x86_64-darwin`

  :fast_forward: 1 package marked as broken and skipped:

- netbox_3_7

  :x: 4 packages failed to build:

- python312Packages.wagtail-localize
- python312Packages.wagtail-localize.dist
- python313Packages.wagtail-localize
- python313Packages.wagtail-localize.dist

  :white_check_mark: 36 packages built:

- litellm
- litellm.dist
- netbox (netbox_4_2)
- netbox_4_1
- python312Packages.django-rq
- python312Packages.django-rq.dist
- python312Packages.netbox-bgp
- python312Packages.netbox-bgp.dist
- python312Packages.netbox-documents
- python312Packages.netbox-documents.dist
- python312Packages.netbox-floorplan-plugin
- python312Packages.netbox-floorplan-plugin.dist
- python312Packages.netbox-plugin-prometheus-sd
- python312Packages.netbox-plugin-prometheus-sd.dist
- python312Packages.netbox-reorder-rack
- python312Packages.netbox-reorder-rack.dist
- python312Packages.netbox-routing
- python312Packages.netbox-routing.dist
- python312Packages.rq
- python312Packages.rq.dist
- python313Packages.django-rq
- python313Packages.django-rq.dist
- python313Packages.netbox-bgp
- python313Packages.netbox-bgp.dist
- python313Packages.netbox-documents
- python313Packages.netbox-documents.dist
- python313Packages.netbox-plugin-prometheus-sd
- python313Packages.netbox-plugin-prometheus-sd.dist
- python313Packages.netbox-reorder-rack
- python313Packages.netbox-reorder-rack.dist
- python313Packages.netbox-routing
- python313Packages.netbox-routing.dist
- python313Packages.rq
- python313Packages.rq.dist
- recon-ng
- recon-ng.dist

---
### `aarch64-darwin`

  :fast_forward: 1 package marked as broken and skipped:

- netbox_3_7

  :x: 4 packages failed to build:

- python312Packages.wagtail-localize
- python312Packages.wagtail-localize.dist
- python313Packages.wagtail-localize
- python313Packages.wagtail-localize.dist

  :white_check_mark: 36 packages built:

- litellm
- litellm.dist
- netbox (netbox_4_2)
- netbox_4_1
- python312Packages.django-rq
- python312Packages.django-rq.dist
- python312Packages.netbox-bgp
- python312Packages.netbox-bgp.dist
- python312Packages.netbox-documents
- python312Packages.netbox-documents.dist
- python312Packages.netbox-floorplan-plugin
- python312Packages.netbox-floorplan-plugin.dist
- python312Packages.netbox-plugin-prometheus-sd
- python312Packages.netbox-plugin-prometheus-sd.dist
- python312Packages.netbox-reorder-rack
- python312Packages.netbox-reorder-rack.dist
- python312Packages.netbox-routing
- python312Packages.netbox-routing.dist
- python312Packages.rq
- python312Packages.rq.dist
- python313Packages.django-rq
- python313Packages.django-rq.dist
- python313Packages.netbox-bgp
- python313Packages.netbox-bgp.dist
- python313Packages.netbox-documents
- python313Packages.netbox-documents.dist
- python313Packages.netbox-plugin-prometheus-sd
- python313Packages.netbox-plugin-prometheus-sd.dist
- python313Packages.netbox-reorder-rack
- python313Packages.netbox-reorder-rack.dist
- python313Packages.netbox-routing
- python313Packages.netbox-routing.dist
- python313Packages.rq
- python313Packages.rq.dist
- recon-ng
- recon-ng.dist
