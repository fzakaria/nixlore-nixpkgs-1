From: "Maxwell Rupp" <gig@gignsky.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/28] maintainers: add gignsky
Date: Wed, 28 May 2025 15:48:39 +0000
Message-ID: <411780.patch.2b87273d69ab@nixpkgs.nixlore.dev>
In-Reply-To: <411780@nixpkgs.nixlore.dev>
References: <411780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411780/commits/2b87273d69abb934db299231909d618f5128912d
X-GitHub-Login: gignsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 1fe6c64c6000..4cfb5b115e96 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -9090,6 +9090,12 @@
     name = "Jack connors";
     keys = [ { fingerprint = "21DF 8034 B212 EDFF 9F19  9C19 F65B 7583 7ABF D019"; } ];
   };
+  gignsky = {
+     name = "Maxwell Rupp";
+     email = "gig@gignsky.com";
+     github = "gignsky";
+     githubId = 13265812;
+   };
   gila = {
     email = "jeffry.molanus@gmail.com";
     github = "gila";
