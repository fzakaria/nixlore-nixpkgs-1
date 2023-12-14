From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/11] Testing
Date: Thu, 14 Dec 2023 22:12:04 +0000
Message-ID: <274313.patch.db49a2a9ef2e@nixpkgs.nixlore.dev>
In-Reply-To: <274313@nixpkgs.nixlore.dev>
References: <274313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274313/commits/db49a2a9ef2eb625d4bb677b8914ff6a4e33c9f5
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/simulide/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/si/simulide/package.nix b/pkgs/by-name/si/simulide/package.nix
index 891437d425ba..ba8a01208fd6 100644
--- a/pkgs/by-name/si/simulide/package.nix
+++ b/pkgs/by-name/si/simulide/package.nix
@@ -59,6 +59,12 @@ gccStdenv.mkDerivation {
            CXXCPP=${gccStdenv.cc}/bin/${gccStdenv.cc.targetPrefix}cpp \
            LD=${gccStdenv.cc}/bin/${gccStdenv.cc.targetPrefix}ld
 
+    $CC || true
+    $CXX || true
+    $LINK || true
+    $CPP || true
+    $LD || true
+
     cat SimulIDE.pro
   '';
 
