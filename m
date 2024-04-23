From: "Sebastian Sellmeier" <mail@sebastian-sellmeier.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnomeExtensions: auto-update
Date: Tue, 23 Apr 2024 07:16:54 +0000
Message-ID: <306197.patch.4c4df4766a58@nixpkgs.nixlore.dev>
In-Reply-To: <306197@nixpkgs.nixlore.dev>
References: <306197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306197/commits/4c4df4766a584111edb8b5fd50ee35b50a95b51c
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gnome/extensions/extensionRenames.nix     |   3 +
 .../desktops/gnome/extensions/extensions.json | 278 +++++++++++-------
 2 files changed, 174 insertions(+), 107 deletions(-)

[nixlore: this patch is 551025 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/desktops/gnome/extensions/extensionRenames.nix b/pkgs/desktops/gnome/extensions/extensionRenames.nix
diff --git a/pkgs/desktops/gnome/extensions/extensions.json b/pkgs/desktops/gnome/extensions/extensions.json

The whole patch: https://github.com/NixOS/nixpkgs/commit/4c4df4766a584111edb8b5fd50ee35b50a95b51c.patch
