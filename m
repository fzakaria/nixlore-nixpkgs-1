From: "EOWNERDEAD" <eownerdead@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add eownerdead
Date: Mon, 25 Dec 2023 15:56:15 +0000
Message-ID: <276732.patch.cd3a15fdd670@nixpkgs.nixlore.dev>
In-Reply-To: <276732@nixpkgs.nixlore.dev>
References: <276732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276732/commits/cd3a15fdd67051b0f53915d0bbde26c6d6ede206
X-GitHub-Login: eownerdead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 59770def79fc..35e060ee0035 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -5437,6 +5437,15 @@
     githubId = 418227;
     name = "Jean-Philippe Braun";
   };
+  eownerdead = {
+    name = "EOWNERDEAD";
+    email = "eownerdead@disroot.org";
+    github = "eownerdead";
+    githubId = 141208772;
+    keys = [{
+      fingerprint = "4715 17D6 2495 A273 4DDB  5661 009E 5630 5CA5 4D63";
+    }];
+  };
   eperuffo = {
     email = "info@emanueleperuffo.com";
     github = "emanueleperuffo";
