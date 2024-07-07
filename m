From: "FelipeFTN" <felipe.tenorio123456@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gnomeExtensions: auto-update
Date: Sun, 07 Jul 2024 18:28:40 +0000
Message-ID: <325325.patch.108cce25ede3@nixpkgs.nixlore.dev>
In-Reply-To: <325325@nixpkgs.nixlore.dev>
References: <325325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325325/commits/108cce25ede38dc3559766451fa385a857505b49
X-GitHub-Login: FelipeFTN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../desktops/gnome/extensions/collisions.json |  17 +-
 .../desktops/gnome/extensions/extensions.json | 387 +++++++++++-------
 2 files changed, 241 insertions(+), 163 deletions(-)

[nixlore: this patch is 618995 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/desktops/gnome/extensions/collisions.json b/pkgs/desktops/gnome/extensions/collisions.json
diff --git a/pkgs/desktops/gnome/extensions/extensions.json b/pkgs/desktops/gnome/extensions/extensions.json

The whole patch: https://github.com/NixOS/nixpkgs/commit/108cce25ede38dc3559766451fa385a857505b49.patch
