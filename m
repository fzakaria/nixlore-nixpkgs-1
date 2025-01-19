From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] python312Packages.netbox-topology-views: init at 4.1.0
Date: Sun, 19 Jan 2025 18:02:37 +0000
Message-ID: <374623.c2600963081@nixpkgs.nixlore.dev>
In-Reply-To: <374623@nixpkgs.nixlore.dev>
References: <374623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374623#issuecomment-2600963081
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 374623`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python311Packages.netbox-topology-views
- python311Packages.netbox-topology-views.dist

  :white_check_mark: 2 packages built:

- python312Packages.netbox-topology-views
- python312Packages.netbox-topology-views.dist

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- python311Packages.netbox-topology-views
- python311Packages.netbox-topology-views.dist

  :white_check_mark: 2 packages built:

- python312Packages.netbox-topology-views
- python312Packages.netbox-topology-views.dist

---

The error is:
```
ModuleNotFoundError: No module named 'django'
```
Edit: https://github.com/NixOS/nixpkgs/pull/374515#issuecomment-2598146845
