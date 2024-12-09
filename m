From: "Pogobanane" <aenderboy@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] gnomeExtensions: auto-update
Date: Mon, 09 Dec 2024 21:33:03 +0000
Message-ID: <363731.patch.932fd36c9e5d@nixpkgs.nixlore.dev>
In-Reply-To: <363731@nixpkgs.nixlore.dev>
References: <363731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363731/commits/932fd36c9e5d39164a2f037a85e97890b02112e9
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 965d4fdc0ac2a62158aa2e6dd2bbf274d1039fde)
---
 .../desktops/gnome/extensions/collisions.json |   8 +
 .../desktops/gnome/extensions/extensions.json | 729 +++++++++++-------
 2 files changed, 454 insertions(+), 283 deletions(-)

[nixlore: this patch is 951849 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/desktops/gnome/extensions/collisions.json b/pkgs/desktops/gnome/extensions/collisions.json
diff --git a/pkgs/desktops/gnome/extensions/extensions.json b/pkgs/desktops/gnome/extensions/extensions.json

The whole patch: https://github.com/NixOS/nixpkgs/commit/932fd36c9e5d39164a2f037a85e97890b02112e9.patch
