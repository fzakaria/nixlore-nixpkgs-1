From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [24.11] varnish75: apply patch for CVE-2025-30346
Date: Sat, 05 Apr 2025 21:45:29 +0000
Message-ID: <394351.c2781105303@nixpkgs.nixlore.dev>
In-Reply-To: <394351@nixpkgs.nixlore.dev>
References: <394351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394351#issuecomment-2781105303
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 394351`

---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- collectd
- prometheus-varnish-exporter
- varnish (varnish75)
- varnish.dev (varnish75.dev)
- varnish.man (varnish75.man)

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- collectd
- prometheus-varnish-exporter
- varnish (varnish75)
- varnish.dev (varnish75.dev)
- varnish.man (varnish75.man)

---
### `x86_64-darwin`

  :x: 4 packages failed to build:

- prometheus-varnish-exporter
- varnish (varnish75)
- varnish.dev (varnish75.dev)
- varnish.man (varnish75.man)

---
### `aarch64-darwin`

  :x: 4 packages failed to build:

- prometheus-varnish-exporter
- varnish (varnish75)
- varnish.dev (varnish75.dev)
- varnish.man (varnish75.man)

---

The darwin failures look network, thus darwin-sandbox, related.
