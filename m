From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.proxmox-sdk: init at 0.0.15; python3Packages.netbox-sdk: init at 0.0.13; python3Packages.proxbox-api: init at 0.0.23.post2; netboxPlugins.netbox-proxbox: init at 0.0.27
Date: Sun, 27 Sep 2026 17:44:50 +0000
Message-ID: <374518.c5858240937@nixpkgs.nixlore.dev>
In-Reply-To: <374518@nixpkgs.nixlore.dev>
References: <374518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374518#issuecomment-5858240937
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d5406bd`](https://github.com/Defelo/nixpkgs-review-gha/commit/d5406bd898086f9664e811afd875cd573ad6f860))

Command: `nixpkgs-review pr 374518`
Commit: [`f744862c414b06dea104771b626aec3cc8037d52`](https://github.com/NixOS/nixpkgs/commit/f744862c414b06dea104771b626aec3cc8037d52) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f744862c414b06dea104771b626aec3cc8037d52..pull/374518/head))
Merge: [`157ee6acdf17bc659e77fa575d1af50b47012927`](https://github.com/NixOS/nixpkgs/commit/157ee6acdf17bc659e77fa575d1af50b47012927)

Triggered by @felbinger (26925347)
Logs: https://github.com/felbinger/nixpkgs-review-gha/actions/runs/36335870232/attempts/1

---
### `x86_64-linux`
:x: 4 packages failed to build:

- python313Packages.netbox-sdk
- python313Packages.proxbox-api
- python314Packages.netbox-sdk
- python314Packages.proxbox-api
:white_check_mark: 3 packages built:

- python313Packages.proxmox-sdk
- python314Packages.proxmox-sdk
- netboxPlugins.netbox-proxbox

---
### `aarch64-linux`
:x: 4 packages failed to build:

- python313Packages.netbox-sdk
- python313Packages.proxbox-api
- python314Packages.netbox-sdk
- python314Packages.proxbox-api
:white_check_mark: 3 packages built:

- python313Packages.proxmox-sdk
- python314Packages.proxmox-sdk
- netboxPlugins.netbox-proxbox

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 6 packages failed to build:

- python313Packages.netbox-sdk
- python313Packages.proxbox-api
- python313Packages.proxmox-sdk
- python314Packages.netbox-sdk
- python314Packages.proxbox-api
- python314Packages.proxmox-sdk
