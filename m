From: "Michael Livshin" <mlivshin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnomeExtensions: auto-update
Date: Fri, 11 Jul 2025 20:57:10 +0000
Message-ID: <424424.patch.dadce2dd0361@nixpkgs.nixlore.dev>
In-Reply-To: <424424@nixpkgs.nixlore.dev>
References: <424424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424424/commits/dadce2dd0361a11214b20669f53c69927c20ed26
X-GitHub-Login: cmm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../desktops/gnome/extensions/collisions.json |   1 +
 .../gnome/extensions/extensionRenames.nix     |   1 +
 .../desktops/gnome/extensions/extensions.json | 462 +++++++++++-------
 3 files changed, 299 insertions(+), 165 deletions(-)

[nixlore: this patch is 577012 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/desktops/gnome/extensions/collisions.json b/pkgs/desktops/gnome/extensions/collisions.json
diff --git a/pkgs/desktops/gnome/extensions/extensionRenames.nix b/pkgs/desktops/gnome/extensions/extensionRenames.nix
diff --git a/pkgs/desktops/gnome/extensions/extensions.json b/pkgs/desktops/gnome/extensions/extensions.json

The whole patch: https://github.com/NixOS/nixpkgs/commit/dadce2dd0361a11214b20669f53c69927c20ed26.patch
