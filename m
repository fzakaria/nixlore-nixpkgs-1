From: "Raf Gemmail" <rafiq@dreamthought.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] maintainers: add fiq
Date: Sat, 20 Jul 2024 09:58:12 +0000
Message-ID: <328629.patch.edbc7d0a8791@nixpkgs.nixlore.dev>
In-Reply-To: <328629@nixpkgs.nixlore.dev>
References: <328629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328629/commits/edbc7d0a87914e487cc3d25370805ba3cca5c8b5
X-GitHub-Login: fiq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 87051d27b230..6ae1056d616a 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -6628,6 +6628,12 @@
     githubId = 5741401;
     name = "Tim Windelschmidt";
   };
+  fiq = {
+    email = "raf+git@dreamthought.com";
+    github = "fiq";
+    githubId = 236293;
+    name = "Raf Gemmail";
+  };
   firefly-cpp = {
     email = "iztok@iztok-jr-fister.eu";
     github = "firefly-cpp";
