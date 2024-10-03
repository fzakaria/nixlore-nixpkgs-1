From: "Ryan Horiguchi" <ryan.horiguchi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnomeExtensions: auto-update
Date: Thu, 03 Oct 2024 22:00:34 +0000
Message-ID: <346261.patch.9ae227b4275f@nixpkgs.nixlore.dev>
In-Reply-To: <346261@nixpkgs.nixlore.dev>
References: <346261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346261/commits/9ae227b4275f3bfb5bfa6ddc6db734ac66758f77
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../desktops/gnome/extensions/collisions.json |   24 +-
 .../desktops/gnome/extensions/extensions.json | 1442 ++++++++++-------
 2 files changed, 828 insertions(+), 638 deletions(-)

[nixlore: this patch is 2272490 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/desktops/gnome/extensions/collisions.json b/pkgs/desktops/gnome/extensions/collisions.json
diff --git a/pkgs/desktops/gnome/extensions/extensions.json b/pkgs/desktops/gnome/extensions/extensions.json

The whole patch: https://github.com/NixOS/nixpkgs/commit/9ae227b4275f3bfb5bfa6ddc6db734ac66758f77.patch
