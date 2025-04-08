From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.systems: deprecate `==` comparison between elaborated platforms
Date: Tue, 08 Apr 2025 21:13:41 +0000
Message-ID: <380005.c2787676272@nixpkgs.nixlore.dev>
In-Reply-To: <380005@nixpkgs.nixlore.dev>
References: <380005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380005#issuecomment-2787676272
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 380005`

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- cura
- netbox_3_7

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 2 packages failed to build:

- python312Packages.wagtail-localize
- python312Packages.wagtail-localize.dist

  :white_check_mark: 95 packages built:

- alerta-server
- alerta-server.dist
- frigate
- gns3-gui
- gns3-gui.dist
- gns3-server
- gns3-server.dist
- kdePackages.drkonqi
- kdePackages.drkonqi.debug
- kdePackages.drkonqi.dev
- kdePackages.drkonqi.devtools
- ledfx
- ledfx.dist
- litellm
- litellm.dist
- matrix-synapse
- matrix-synapse-plugins.matrix-synapse-ldap3
- matrix-synapse-plugins.matrix-synapse-ldap3.dist
- matrix-synapse-plugins.matrix-synapse-mjolnir-antispam
- matrix-synapse-plugins.matrix-synapse-mjolnir-antispam.dist
- matrix-synapse-plugins.matrix-synapse-s3-storage-provider
- matrix-synapse-plugins.matrix-synapse-s3-storage-provider.dist
- matrix-synapse-plugins.matrix-synapse-shared-secret-auth
- matrix-synapse-plugins.matrix-synapse-shared-secret-auth.dist
- matrix-synapse-unwrapped
- matrix-synapse-unwrapped.dist
- moodle-dl
- moodle-dl.dist
- mozphab
- mozphab.dist
- netbox (netbox_4_2)
- netbox_4_1
- nixpkgs-manual
- notus-scanner (python312Packages.notus-scanner)
- notus-scanner.dist (python312Packages.notus-scanner.dist)
- octoprint
- octoprint.dist
- ospd-openvas
- ospd-openvas.dist
- peering-manager
- protonvpn-gui
- protonvpn-gui.dist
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
- python312Packages.proton-vpn-api-core
- python312Packages.proton-vpn-api-core.dist
- python312Packages.proton-vpn-network-manager
- python312Packages.proton-vpn-network-manager.dist
- python312Packages.rq
- python312Packages.rq.dist
- python312Packages.sentry-sdk (python312Packages.sentry-sdk_1)
- python312Packages.sentry-sdk.dist (python312Packages.sentry-sdk_1.dist)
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
- recon-ng
- recon-ng.dist
- skytemple
- skytemple.dist
- tribler

---

Note wagtail-localize is failing on master, so is likely unrelated to this PR
