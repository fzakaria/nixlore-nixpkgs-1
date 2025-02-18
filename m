From: "Preston Pan" <ret2pop@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] maintainers: add ret2pop
Date: Tue, 18 Feb 2025 07:36:05 +0000
Message-ID: <383034.patch.a7dee58c3909@nixpkgs.nixlore.dev>
In-Reply-To: <383034@nixpkgs.nixlore.dev>
References: <383034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383034/commits/a7dee58c3909be61a073b34cd31b89f6f985e269
X-GitHub-Login: ret2pop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix                             | 6 ++++++
 .../networking/octodns/providers/cloudflare/default.nix     | 2 +-
 2 files changed, 7 insertions(+), 1 deletion(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 848715a38ba7..486c2380238b 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -19729,6 +19729,12 @@
     github = "Reputable2772";
     githubId = 153411261;
   };
+  ret2pop = {
+    email = "ret2pop@gmail.com";
+    github = "ret2pop";
+    githubId = 135050157;
+    name = "Preston Pan";
+  };
   rettetdemdativ = {
     email = "michael@koeppl.dev";
     github = "rettetdemdativ";
diff --git a/pkgs/tools/networking/octodns/providers/cloudflare/default.nix b/pkgs/tools/networking/octodns/providers/cloudflare/default.nix
index d2311ac859ba..11e924e57a10 100644
--- a/pkgs/tools/networking/octodns/providers/cloudflare/default.nix
+++ b/pkgs/tools/networking/octodns/providers/cloudflare/default.nix
@@ -43,6 +43,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/octodns/octodns-cloudflare/";
     changelog = "https://github.com/octodns/octodns-cloudflare/blob/${version}/CHANGELOG.md";
     license = lib.licenses.mit;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ ret2pop ];
   };
 }
