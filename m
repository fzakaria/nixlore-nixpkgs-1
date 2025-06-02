From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add b-m-f
Date: Mon, 02 Jun 2025 00:51:50 +0000
Message-ID: <413092.patch.bc45e0df13f3@nixpkgs.nixlore.dev>
In-Reply-To: <413092@nixpkgs.nixlore.dev>
References: <413092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413092/commits/bc45e0df13f36e7878164cf19c6de275e91663f6
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Became maintainer of nixos/jupyter in https://github.com/NixOS/nixpkgs/pull/367106.
This error was not caught since meta.maintainer in nixos modules are not at the time of writing evaluated
---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index d2f8aa0900da..66b8a51551ba 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -2644,6 +2644,12 @@
     githubId = 9315;
     name = "Zhong Jianxin";
   };
+  b-m-f = {
+    email = "maximilian@sodawa.com";
+    github = "b-m-f";
+    githubId = 2843450;
+    name = "Maximilian Ehlers";
+  };
   b-rodrigues = {
     email = "bruno@brodrigues.co";
     github = "b-rodrigues";
