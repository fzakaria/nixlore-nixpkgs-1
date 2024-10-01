From: "gyaruwizard" <gyaruwizard@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Update ruby-packages.nix
Date: Tue, 01 Oct 2024 18:19:10 +0000
Message-ID: <345746.patch.3fcec6654d7e@nixpkgs.nixlore.dev>
In-Reply-To: <345746@nixpkgs.nixlore.dev>
References: <345746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345746/commits/3fcec6654d7e731f2f9e9467ac18b4c033eab948
X-GitHub-Login: gyaruwizard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/ruby-packages.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/top-level/ruby-packages.nix b/pkgs/top-level/ruby-packages.nix
index 05a7be580b0e..da71691f06d6 100644
--- a/pkgs/top-level/ruby-packages.nix
+++ b/pkgs/top-level/ruby-packages.nix
@@ -4067,6 +4067,16 @@
     };
     version = "2.6.13";
   };
+  zlib = {
+    groups = ["default"];
+    platforms = [];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "sha256-9huwMTm74lbDa6me+f7OH7Ij6QNO2eX6PdsViNmavHE=";
+      type = "gem";
+    };
+    version = "3.1.1";
+  };
   zookeeper = {
     groups = ["default"];
     platforms = [];
