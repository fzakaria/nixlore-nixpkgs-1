From: "cyewashish" <wawashish@cyekaivy.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update maintainer-list.nix
Date: Sun, 08 Sep 2024 19:58:14 +0000
Message-ID: <340584.patch.601c8ea219b1@nixpkgs.nixlore.dev>
In-Reply-To: <340584@nixpkgs.nixlore.dev>
References: <340584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340584/commits/601c8ea219b18acd093662a20f4401ec77c1db31
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 2aa4845b8096..fe445e99f7fd 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -4386,6 +4386,10 @@
 
     keys = [ { fingerprint = "BBED 1B08 8CED 7F95 8917 FBE8 5004 F0FA D051 576D"; } ];
   };
+  cyewashish = {
+    name = "Cyewashish";
+    email = "wawashish@cyekaivy.dev";
+  };
   cynerd = {
     name = "Karel Kočí";
     email = "cynerd@email.cz";
