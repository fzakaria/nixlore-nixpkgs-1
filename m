From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] tomb: fix meta.license
Date: Wed, 18 Oct 2023 01:04:18 +0000
Message-ID: <261750.patch.db4c847f8697@nixpkgs.nixlore.dev>
In-Reply-To: <261750@nixpkgs.nixlore.dev>
References: <261750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261750/commits/db4c847f869761e50042264d86230fbb1b000d58
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/tomb/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/tomb/default.nix b/pkgs/os-specific/linux/tomb/default.nix
index 4fad6e7547ea..9c97377cfe04 100644
--- a/pkgs/os-specific/linux/tomb/default.nix
+++ b/pkgs/os-specific/linux/tomb/default.nix
@@ -71,7 +71,7 @@ stdenv.mkDerivation rec {
     description = "File encryption on GNU/Linux";
     homepage = "https://www.dyne.org/software/tomb/";
     changelog = "https://github.com/dyne/Tomb/blob/v${version}/ChangeLog.md";
-    license = licenses.gpl3;
+    license = licenses.gpl3Only;
     mainProgram = "tomb";
     maintainers = with maintainers; [ peterhoeg anthonyroussel ];
     platforms = platforms.linux;
