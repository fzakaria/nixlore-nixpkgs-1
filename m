From: "cyewashish" <wawashish@cyekaivy.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Update maintainer-list.nix
Date: Mon, 09 Sep 2024 01:46:03 +0000
Message-ID: <340647.patch.898af682bb0a@nixpkgs.nixlore.dev>
In-Reply-To: <340647@nixpkgs.nixlore.dev>
References: <340647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340647/commits/898af682bb0a71b666916e1c289138f1d3e8df98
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
