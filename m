From: "Pogobanane" <aenderboy@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] gnomeExtensions: auto-update
Date: Tue, 03 Dec 2024 09:49:21 +0000
Message-ID: <361400.patch.965d4fdc0ac2@nixpkgs.nixlore.dev>
In-Reply-To: <361400@nixpkgs.nixlore.dev>
References: <361400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361400/commits/965d4fdc0ac2a62158aa2e6dd2bbf274d1039fde
X-GitHub-Login: pogoba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../desktops/gnome/extensions/collisions.json |   8 +
 .../desktops/gnome/extensions/extensions.json | 729 +++++++++++-------
 2 files changed, 454 insertions(+), 283 deletions(-)

[nixlore: this patch is 951780 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/desktops/gnome/extensions/collisions.json b/pkgs/desktops/gnome/extensions/collisions.json
diff --git a/pkgs/desktops/gnome/extensions/extensions.json b/pkgs/desktops/gnome/extensions/extensions.json

The whole patch: https://github.com/NixOS/nixpkgs/commit/965d4fdc0ac2a62158aa2e6dd2bbf274d1039fde.patch
