From: "sbancuz" <sbancuz@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Add me as maintaner for this package
Date: Sat, 12 Oct 2024 12:39:46 +0000
Message-ID: <348084.patch.888d97179c76@nixpkgs.nixlore.dev>
In-Reply-To: <348084@nixpkgs.nixlore.dev>
References: <348084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348084/commits/888d97179c76c7cf7a9c720b0268ade014fdeeed
X-GitHub-Login: sbancuz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't actually know if this is the process, but it can't run nix-env
without a maintainer so...
---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 7b0e36de4a3c..1de9b0a7b8a4 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -19038,6 +19038,12 @@
     githubId = 720864;
     name = "Sébastien Bourdeauducq";
   };
+  sbancuz = {
+    email = "sbancuz@protonmail.com";
+    github = "sbancuz";
+    githubId = 43883450;
+    name = "sbancuz";
+  };
   sbellem = {
     email = "sbellem@gmail.com";
     github = "sbellem";
