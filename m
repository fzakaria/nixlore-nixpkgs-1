From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] netbox: 4.1.3 -> 4.1.7
Date: Thu, 02 Jan 2025 19:51:54 +0000
Message-ID: <370059.c2568292764@nixpkgs.nixlore.dev>
In-Reply-To: <370059@nixpkgs.nixlore.dev>
References: <370059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370059#issuecomment-2568292764
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 370059`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python311Packages.netbox-plugin-prometheus-sd
- python311Packages.netbox-plugin-prometheus-sd.dist

  :white_check_mark: 15 packages built:

- netbox
- python311Packages.netbox-bgp
- python311Packages.netbox-bgp.dist
- python311Packages.netbox-documents
- python311Packages.netbox-documents.dist
- python311Packages.netbox-reorder-rack
- python311Packages.netbox-reorder-rack.dist
- python312Packages.netbox-bgp
- python312Packages.netbox-bgp.dist
- python312Packages.netbox-documents
- python312Packages.netbox-documents.dist
- python312Packages.netbox-plugin-prometheus-sd
- python312Packages.netbox-plugin-prometheus-sd.dist
- python312Packages.netbox-reorder-rack
- python312Packages.netbox-reorder-rack.dist

---
### `x86_64-darwin`

  :x: 17 packages failed to build:

- netbox
- python311Packages.netbox-bgp
- python311Packages.netbox-bgp.dist
- python311Packages.netbox-documents
- python311Packages.netbox-documents.dist
- python311Packages.netbox-plugin-prometheus-sd
- python311Packages.netbox-plugin-prometheus-sd.dist
- python311Packages.netbox-reorder-rack
- python311Packages.netbox-reorder-rack.dist
- python312Packages.netbox-bgp
- python312Packages.netbox-bgp.dist
- python312Packages.netbox-documents
- python312Packages.netbox-documents.dist
- python312Packages.netbox-plugin-prometheus-sd
- python312Packages.netbox-plugin-prometheus-sd.dist
- python312Packages.netbox-reorder-rack
- python312Packages.netbox-reorder-rack.dist

---
### `aarch64-darwin`

  :x: 16 packages failed to build:

- python311Packages.netbox-bgp
- python311Packages.netbox-bgp.dist
- python311Packages.netbox-documents
- python311Packages.netbox-documents.dist
- python311Packages.netbox-plugin-prometheus-sd
- python311Packages.netbox-plugin-prometheus-sd.dist
- python311Packages.netbox-reorder-rack
- python311Packages.netbox-reorder-rack.dist
- python312Packages.netbox-bgp
- python312Packages.netbox-bgp.dist
- python312Packages.netbox-documents
- python312Packages.netbox-documents.dist
- python312Packages.netbox-plugin-prometheus-sd
- python312Packages.netbox-plugin-prometheus-sd.dist
- python312Packages.netbox-reorder-rack
- python312Packages.netbox-reorder-rack.dist

  :white_check_mark: 1 package built:

- netbox

---

The failure on linux is happening on the target branch, too.

No idea what happened for the darwin builds, running it again now.
