From: "Michal Sojka" <michal.sojka@cvut.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] libtracefs: remove unused argument
Date: Sun, 04 Aug 2024 07:43:46 +0000
Message-ID: <332184.patch.bf0bf51934fe@nixpkgs.nixlore.dev>
In-Reply-To: <332184@nixpkgs.nixlore.dev>
References: <332184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332184/commits/bf0bf51934fe869f6a3d5693de81d04fcdba00f0
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/libtracefs/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/os-specific/linux/libtracefs/default.nix b/pkgs/os-specific/linux/libtracefs/default.nix
index 288a2b0629ba..d96f028e39aa 100644
--- a/pkgs/os-specific/linux/libtracefs/default.nix
+++ b/pkgs/os-specific/linux/libtracefs/default.nix
@@ -7,7 +7,6 @@
 , xmlto
 , docbook_xml_dtd_45
 , docbook_xsl
-, coreutils
 , valgrind
 , sourceHighlight
 , meson
