From: "Callum Leslie" <git@cleslie.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: update callumio's gpg keys
Date: Sun, 15 Sep 2024 13:27:21 +0000
Message-ID: <342067.patch.dec9bb30aa61@nixpkgs.nixlore.dev>
In-Reply-To: <342067@nixpkgs.nixlore.dev>
References: <342067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342067/commits/dec9bb30aa61cd726e6548f1dacc75a81dcb59b1
X-GitHub-Login: callumio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 156f700c49a3..a2bc4ec14cfc 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -3239,7 +3239,10 @@
     github = "callumio";
     githubId = 16057677;
     name = "Callum Leslie";
-    keys = [ { fingerprint = "BC82 4BB5 1656 D144 285E  A0EC D382 C4AF EECE AA90"; } ];
+    keys = [
+      { fingerprint = "BC82 4BB5 1656 D144 285E  A0EC D382 C4AF EECE AA90"; }
+      { fingerprint = "890B 06FB 209A 3E44 9491  C028 03B0 1F42 7831 BCFD"; }
+    ];
   };
   calvertvl = {
     email = "calvertvl@gmail.com";
