From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.python-wayland-extra: init at 0.7.0, python3Packages.streamcontroller-streamdeck: init at 0.1.5, Streamcontroller: 1.5.0-beta.8 -> 1.5.0-beta.12
Date: Sat, 26 Jul 2025 22:38:14 +0000
Message-ID: <416567.r3058573623@nixpkgs.nixlore.dev>
In-Reply-To: <416567@nixpkgs.nixlore.dev>
References: <416567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416567#pullrequestreview-3058573623
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

All functionality seemingly working, at least from what I've tested on x86_64-linux.

## `nixpkgs-review` result for [#416567](https://github.com/NixOS/nixpkgs/pull/416567)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 416567`

Logs: https://github.com/keenanweaver/nixpkgs-review-gha/actions/runs/16544533428

---
### `x86_64-linux`

  :white_check_mark: 9 packages built:

- python312Packages.python-wayland-extra
- python312Packages.python-wayland-extra.dist
- python312Packages.streamcontroller-streamdeck
- python312Packages.streamcontroller-streamdeck.dist
- python313Packages.python-wayland-extra
- python313Packages.python-wayland-extra.dist
- python313Packages.streamcontroller-streamdeck
- python313Packages.streamcontroller-streamdeck.dist
- streamcontroller

---
### `aarch64-linux`

  :white_check_mark: 9 packages built:

- python312Packages.python-wayland-extra
- python312Packages.python-wayland-extra.dist
- python312Packages.streamcontroller-streamdeck
- python312Packages.streamcontroller-streamdeck.dist
- python313Packages.python-wayland-extra
- python313Packages.python-wayland-extra.dist
- python313Packages.streamcontroller-streamdeck
- python313Packages.streamcontroller-streamdeck.dist
- streamcontroller

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- python312Packages.streamcontroller-streamdeck
- python312Packages.streamcontroller-streamdeck.dist
- python313Packages.streamcontroller-streamdeck
- python313Packages.streamcontroller-streamdeck.dist

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- python312Packages.streamcontroller-streamdeck
- python312Packages.streamcontroller-streamdeck.dist
- python313Packages.streamcontroller-streamdeck
- python313Packages.streamcontroller-streamdeck.dist

Reviewed-by: keenanweaver <keenanweaver@users.noreply.github.com>
