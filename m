From: "Patrick Hofmann" <git@hfmnn.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] Added to mainters list
Date: Wed, 12 Feb 2025 08:10:37 +0000
Message-ID: <381390.patch.12c5268aa516@nixpkgs.nixlore.dev>
In-Reply-To: <381390@nixpkgs.nixlore.dev>
References: <381390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381390/commits/12c5268aa5160911eeaec735b94938dad5edc909
X-GitHub-Login: pahofmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index dedf71ae8518..89cee97d5249 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -17775,6 +17775,12 @@
     name = "Kyler Clay";
     keys = [ { fingerprint = "784B 3623 94E7 8F11 0B9D AE0F 56FD CFA6 2A93 B51E"; } ];
   };
+  pahofmann = {
+    email = "git@hfmnn.com";
+    github = "pahofmann";
+    githubId = 5699104;
+    name = "Patrick Hofmann";
+  };
   paholg = {
     email = "paho@paholg.com";
     github = "paholg";
