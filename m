From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] vimPlugins.lze: 0.4.5 -> 0.4.6
Date: Sun, 26 Jan 2025 08:42:11 +0000
Message-ID: <376920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376920
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixed a slight bug where beforeAll hook was able to modify its arguments name and priority for only startup plugins, and made some performance refactors.

outside of the bug, which most likely nobody encountered, behavior is identical

It is a pure nvim lua plugin with no outside dependencies and no filesystem checks.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/376920
base-commit: 1586c4b142e64b383178ee26884fb7d2a5afcfef
