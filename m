From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] monero-gui: fix desktop icon
Date: Mon, 16 Oct 2023 01:29:34 +0000
Message-ID: <261307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261307
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The icons are currently being installed into the directory `monero.png` instead of as `monero.png` in the `apps` directory, causing the desktop item to appear blank.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/261307
base-commit: 4ef910059530798af9f36376f812488edf39d751
