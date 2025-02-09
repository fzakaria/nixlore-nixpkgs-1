From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.pyzbar: switch to pyproject = true, misc cleanup; use minimal zbar library
Date: Sun, 09 Feb 2025 08:32:36 +0000
Message-ID: <380152.c2646125490@nixpkgs.nixlore.dev>
In-Reply-To: <380152@nixpkgs.nixlore.dev>
References: <380152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380152#issuecomment-2646125490
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 380152`

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- paperless-ngx

  :white_check_mark: 17 packages built:

- healthchecks
- python312Packages.aiounifi
- python312Packages.aiounifi.dist
- python312Packages.devolo-plc-api
- python312Packages.devolo-plc-api.dist
- python312Packages.pyzbar
- python312Packages.pyzbar.dist
- python312Packages.segno
- python312Packages.segno.dist
- python313Packages.aiounifi
- python313Packages.aiounifi.dist
- python313Packages.devolo-plc-api
- python313Packages.devolo-plc-api.dist
- python313Packages.pyzbar
- python313Packages.pyzbar.dist
- python313Packages.segno
- python313Packages.segno.dist

`paperless-ngx` fails due to `python3.12-msal-extensions` (fixed in #380304)
