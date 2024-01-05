From: "Ryan Horiguchi" <ryan.horiguchi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnomeExtensions: auto-update
Date: Fri, 05 Jan 2024 22:21:34 +0000
Message-ID: <279025.patch.0f2a4659abb0@nixpkgs.nixlore.dev>
In-Reply-To: <279025@nixpkgs.nixlore.dev>
References: <279025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279025/commits/0f2a4659abb0263a643dd2dbf8318929371b89c7
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../desktops/gnome/extensions/collisions.json |  16 -
 .../gnome/extensions/extensionRenames.nix     |   3 -
 .../desktops/gnome/extensions/extensions.json | 359 ++++++++++--------
 3 files changed, 196 insertions(+), 182 deletions(-)

[nixlore: this patch is 588046 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/desktops/gnome/extensions/collisions.json b/pkgs/desktops/gnome/extensions/collisions.json
diff --git a/pkgs/desktops/gnome/extensions/extensionRenames.nix b/pkgs/desktops/gnome/extensions/extensionRenames.nix
diff --git a/pkgs/desktops/gnome/extensions/extensions.json b/pkgs/desktops/gnome/extensions/extensions.json

The whole patch: https://github.com/NixOS/nixpkgs/commit/0f2a4659abb0263a643dd2dbf8318929371b89c7.patch
