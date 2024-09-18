From: "Rohit Singh" <rsrohitsingh682@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netdataCloud: enable cloud support for darwin.
Date: Wed, 18 Sep 2024 03:27:03 +0000
Message-ID: <342708.patch.b5e0d4b33656@nixpkgs.nixlore.dev>
In-Reply-To: <342708@nixpkgs.nixlore.dev>
References: <342708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342708/commits/b5e0d4b3365647f0420f8db8dad9214c8461e080
X-GitHub-Login: sinrohit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7afe4acb5f0c..e4f71a8f098d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9552,7 +9552,7 @@ with pkgs;
     protobuf = protobuf_21;
   };
   netdataCloud = netdata.override {
-    withCloud = !stdenv.hostPlatform.isDarwin;
+    withCloud = true;
     withCloudUi = true;
   };
 
