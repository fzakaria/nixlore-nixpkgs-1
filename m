From: "sielicki" <sielicki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/jellyseerr: add package option
Date: Mon, 25 Dec 2023 04:02:09 +0000
Message-ID: <276616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276616
X-GitHub-Login: sielicki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

jellyseerr (due to nextjs limitations) cannot be reverse-proxied under a sub-path unless it's rebuilt.

Rebuilding it to work under a sub-path is trivial (although not implemented in this PR and/or exposed in nixpkgs), but upon doing so, this service will still hardcode the original jellyseerr package unless an overlay is used.

Expose this as an option to make it easier.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/276616
base-commit: 10cbea290552f490a610454a14754b55eadacbcb
