From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: add new key fingerprint for tomasajt
Date: Sat, 13 Apr 2024 20:01:37 +0000
Message-ID: <303894.patch.331ecda35e68@nixpkgs.nixlore.dev>
In-Reply-To: <303894@nixpkgs.nixlore.dev>
References: <303894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303894/commits/331ecda35e68af20714534399b7a3f490775855a
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 5566ed09a27a..4ee843bca847 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -20159,9 +20159,14 @@
     githubId = 62384384;
     matrix = "@tomasajt:matrix.org";
     name = "TomaSajt";
-    keys = [{
-      fingerprint = "8CA9 8016 F44D B717 5B44  6032 F011 163C 0501 22A1";
-    }];
+    keys = [
+      {
+        fingerprint = "8CA9 8016 F44D B717 5B44  6032 F011 163C 0501 22A1";
+      }
+      {
+        fingerprint = "5657 97AD 41B5 BC82 79CB  044F 1AA0 BCAC A57A 7225";
+      }
+    ];
   };
   tomaskala = {
     email = "public+nixpkgs@tomaskala.com";
