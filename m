From: "fym998" <61316972+fym998@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] kazumi: 1.7.2 -> 1.7.3
Date: Sat, 14 Jun 2025 15:49:29 +0000
Message-ID: <416725.patch.1596105f0aee@nixpkgs.nixlore.dev>
In-Reply-To: <416725@nixpkgs.nixlore.dev>
References: <416725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416725/commits/1596105f0aee4c390d73ad21f4bb79bb0b9eadd4
X-GitHub-Login: fym998
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kazumi/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ka/kazumi/package.nix b/pkgs/by-name/ka/kazumi/package.nix
index 0f6a8490db21..56018c71985b 100644
--- a/pkgs/by-name/ka/kazumi/package.nix
+++ b/pkgs/by-name/ka/kazumi/package.nix
@@ -20,13 +20,13 @@
 
 flutter332.buildFlutterApplication rec {
   pname = "kazumi";
-  version = "1.7.2";
+  version = "1.7.3";
 
   src = fetchFromGitHub {
     owner = "Predidit";
     repo = "Kazumi";
     tag = version;
-    hash = "sha256-ZvpEzDMeL3QW4QdoBqi5FN0Pztof7awGhhH79ADUBS8=";
+    hash = "sha256-Qn8I/Qv2XhE8VBV4/oGi091yW4GIWNrTqOdcUo+AhkI=";
   };
 
   pubspecLock = lib.importJSON ./pubspec.lock.json;
