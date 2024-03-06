From: "Patrick" <patrick@failmail.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] maintainers: add patrickdag
Date: Wed, 06 Mar 2024 17:03:02 +0000
Message-ID: <293817.patch.2562c39884bc@nixpkgs.nixlore.dev>
In-Reply-To: <293817@nixpkgs.nixlore.dev>
References: <293817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293817/commits/2562c39884bcd5c919fe09058825043ce14e3a31
X-GitHub-Login: PatrickDaG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 789da06a6adc..7690f276cf71 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -15482,6 +15482,15 @@
     githubId = 69802930;
     name = "patka";
   };
+  patrickdag = {
+    email = "patrick-nixos@failmail.dev";
+    github = "PatrickDaG";
+    githubId = 58092422;
+    name = "Patrick";
+    keys = [{
+      fingerprint = "5E4C 3D74 80C2 35FE 2F0B  D23F 7DD6 A72E C899 617D";
+    }];
+  };
   patricksjackson = {
     email = "patrick@jackson.dev";
     github = "patricksjackson";
