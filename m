From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] netbox_4_1: 4.1.7 -> 4.1.11
Date: Wed, 23 Apr 2025 12:09:10 +0000
Message-ID: <401083.r2787064045@nixpkgs.nixlore.dev>
In-Reply-To: <401083@nixpkgs.nixlore.dev>
References: <401083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401083#pullrequestreview-2787064045
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Seems to break some plugins:

---

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 401083`

---
### `x86_64-linux`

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

  :white_check_mark: 27 packages built:

- netbox (netbox_4_1)
- python311Packages.netbox-bgp
- python311Packages.netbox-bgp.dist
- python311Packages.netbox-documents
- python311Packages.netbox-documents.dist
- python311Packages.netbox-interface-synchronization
- python311Packages.netbox-interface-synchronization.dist
- python311Packages.netbox-reorder-rack
- python311Packages.netbox-reorder-rack.dist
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
