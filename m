From: "nayeko" <196556004+nayeko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnomeExtensions: auto-update
Date: Mon, 17 Feb 2025 02:53:36 +0000
Message-ID: <382726.patch.b03ec9ebb669@nixpkgs.nixlore.dev>
In-Reply-To: <382726@nixpkgs.nixlore.dev>
References: <382726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382726/commits/b03ec9ebb66998aa47d5ce7c56fa167e17295a6a
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../desktops/gnome/extensions/collisions.json |   6 +-
 .../desktops/gnome/extensions/extensions.json | 917 ++++++++++--------
 2 files changed, 537 insertions(+), 386 deletions(-)

[nixlore: this patch is 1264164 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/desktops/gnome/extensions/collisions.json b/pkgs/desktops/gnome/extensions/collisions.json
diff --git a/pkgs/desktops/gnome/extensions/extensions.json b/pkgs/desktops/gnome/extensions/extensions.json

The whole patch: https://github.com/NixOS/nixpkgs/commit/b03ec9ebb66998aa47d5ce7c56fa167e17295a6a.patch
