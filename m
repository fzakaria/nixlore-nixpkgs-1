From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] knot-dns: fix darwin build by allowing local networking in the sandbox
Date: Wed, 16 Apr 2025 15:24:37 +0000
Message-ID: <399240.c2809939358@nixpkgs.nixlore.dev>
In-Reply-To: <399240@nixpkgs.nixlore.dev>
References: <399240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399240#issuecomment-2809939358
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 399240`

---
### `x86_64-darwin`

  :x: 2 packages failed to build:

- knot-resolver
- knot-resolver.dev

  :white_check_mark: 9 packages built:

- knot-dns
- knot-dns.bin
- knot-dns.dev
- prometheus-knot-exporter
- prometheus-knot-exporter.dist
- python312Packages.libknot
- python312Packages.libknot.dist
- python313Packages.libknot
- python313Packages.libknot.dist

---
### `aarch64-darwin`

  :x: 2 packages failed to build:

- knot-resolver
- knot-resolver.dev

  :white_check_mark: 9 packages built:

- knot-dns
- knot-dns.bin
- knot-dns.dev
- prometheus-knot-exporter
- prometheus-knot-exporter.dist
- python312Packages.libknot
- python312Packages.libknot.dist
- python313Packages.libknot
- python313Packages.libknot.dist
