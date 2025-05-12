From: "Mike A." <git@mikealmel.ooo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add malmeloo
Date: Mon, 12 May 2025 18:46:25 +0000
Message-ID: <406532.patch.5316919ae582@nixpkgs.nixlore.dev>
In-Reply-To: <406532@nixpkgs.nixlore.dev>
References: <406532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406532/commits/5316919ae58275e84afdd22efdc3258ee1bdc930
X-GitHub-Login: malmeloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 97fae26c5682..3cab5b25971a 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -14868,6 +14868,12 @@
     githubId = 117918464;
     keys = [ { fingerprint = "B5ED 595C 8C7E 133C 6B68  63C8 CFEF 1E35 0351 F72D"; } ];
   };
+  malmeloo = {
+    email = "git@mikealmel.ooo";
+    github = "malmeloo";
+    githubId = 32306794;
+    name = "Mike Almeloo";
+  };
   malo = {
     email = "mbourgon@gmail.com";
     github = "malob";
