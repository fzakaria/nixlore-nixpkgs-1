From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/matrix-appservice-irc: fix syscall filter
Date: Sat, 02 Dec 2023 20:08:40 +0000
Message-ID: <271740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271740
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The pre-start script requires `@chown`; the service fails without it.

This was broken in https://github.com/NixOS/nixpkgs/pull/246123. CC @mweinelt.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/271740
base-commit: ab3ea20adfe05a2328b4991612912ef7db67af83
