From: "Andrew Kvalheim" <andrew@kvalhe.im>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] maintainers: add altsalt
Date: Mon, 21 Oct 2024 23:58:33 +0000
Message-ID: <350375.patch.beb1040dfa69@nixpkgs.nixlore.dev>
In-Reply-To: <350375@nixpkgs.nixlore.dev>
References: <350375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350375/commits/beb1040dfa6919cf713d84795c1d85c6099cb674
X-GitHub-Login: AndrewKvalheim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Wm Salt Hale <salt@sal.td>
---
 maintainers/maintainer-list.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 61c68df5a7ff..1163f6eab0df 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -1293,6 +1293,13 @@
     githubId = 45176912;
     name = "Tomasz Hołubowicz";
   };
+  altsalt = {
+    email = "salt@sal.td";
+    github = "altsalt";
+    githubId = 2441328;
+    matrix = "@salt:sal.td";
+    name = "Wm Salt Hale";
+  };
   alunduil = {
     email = "alunduil@gmail.com";
     github = "alunduil";
