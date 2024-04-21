From: "Xandor Schiefer" <me@xandor.co.za>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add zeorin
Date: Sun, 21 Apr 2024 20:05:30 +0000
Message-ID: <305824.patch.447b3eccaf30@nixpkgs.nixlore.dev>
In-Reply-To: <305824@nixpkgs.nixlore.dev>
References: <305824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305824/commits/447b3eccaf30d7a74e61ebd465a5d88897368c31
X-GitHub-Login: zeorin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index f8076c718c21..6600509ccece 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -23018,6 +23018,16 @@
       fingerprint = "1127 F188 280A E312 3619  3329 87E1 7EEF 9B18 B6C9";
     }];
   };
+  zeorin = {
+    name = "Xandor Schiefer";
+    email = "me@xandor.co.za";
+    matrix = "@zeorin:matrix.org";
+    github = "zeorin";
+    githubId = 1187078;
+    keys = [{
+      fingerprint = "863F 093A CF82 D2C8 6FD7  FB74 5E1C 0971 FE4F 665A";
+    }];
+  };
   zeratax = {
     email = "mail@zera.tax";
     github = "zeratax";
