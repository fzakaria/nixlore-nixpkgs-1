From: "atagen" <atagen@boss.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: add atagen
Date: Wed, 08 Jan 2025 03:27:02 +0000
Message-ID: <372016.patch.fc600abaa0aa@nixpkgs.nixlore.dev>
In-Reply-To: <372016@nixpkgs.nixlore.dev>
References: <372016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372016/commits/fc600abaa0aace475c79e21ce285d3a65fca07cc
X-GitHub-Login: atagen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 2acf7936f3f5..2b199da6f8d5 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -2138,6 +2138,11 @@
     name = "aszlig";
     keys = [ { fingerprint = "DD52 6BC7 767D BA28 16C0 95E5 6840 89CE 67EB B691"; } ];
   };
+  atagen = {
+    name = "atagen";
+    github = "atagen";
+    githubId = 11548989;
+  };
   atalii = {
     email = "taliauster@gmail.com";
     github = "atalii";
