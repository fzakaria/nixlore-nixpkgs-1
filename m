From: "h0nIg" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] matplotlib: disable ghostscript to fix license issue
Date: Tue, 18 Mar 2025 17:57:30 +0000
Message-ID: <391031.patch.6910a3fbcffc@nixpkgs.nixlore.dev>
In-Reply-To: <391031@nixpkgs.nixlore.dev>
References: <391031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391031/commits/6910a3fbcffc7cc716dfded152f4451884dadc31
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/matplotlib/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/matplotlib/default.nix b/pkgs/development/python-modules/matplotlib/default.nix
index f07acb53dc69..26d7788bf657 100644
--- a/pkgs/development/python-modules/matplotlib/default.nix
+++ b/pkgs/development/python-modules/matplotlib/default.nix
@@ -58,7 +58,7 @@
   tkinter,
 
   # Ghostscript
-  enableGhostscript ? true,
+  enableGhostscript ? false,
   ghostscript,
 
   # Qt
