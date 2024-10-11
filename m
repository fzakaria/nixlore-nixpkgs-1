From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rdma-core: 52.0 -> 52.1
Date: Fri, 11 Oct 2024 20:17:10 +0000
Message-ID: <347982.patch.b6ced6385157@nixpkgs.nixlore.dev>
In-Reply-To: <347982@nixpkgs.nixlore.dev>
References: <347982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347982/commits/b6ced6385157d08d7d4950481d38987fae9c4ab8
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/rdma-core/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/rdma-core/default.nix b/pkgs/os-specific/linux/rdma-core/default.nix
index ec1bb7bbf35a..518b82d4236b 100644
--- a/pkgs/os-specific/linux/rdma-core/default.nix
+++ b/pkgs/os-specific/linux/rdma-core/default.nix
@@ -15,13 +15,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rdma-core";
-  version = "52.0";
+  version = "52.1";
 
   src = fetchFromGitHub {
     owner = "linux-rdma";
     repo = "rdma-core";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-M4nmnfeEIxsaFO1DJV9jKD/NnkaLHVNXtfTPf2pTDs4=";
+    hash = "sha256-4WEBtgX/JyZaX5EiVqiGvAiB44e1RQafEXJobg9LkZ0=";
   };
 
   strictDeps = true;
