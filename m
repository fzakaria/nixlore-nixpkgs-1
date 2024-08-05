From: "harrys522" <hsackman@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 014/100] Updated commit and output config to the same directory as the binary.
Date: Mon, 05 Aug 2024 04:06:23 +0000
Message-ID: <332392.patch.7f02291da006@nixpkgs.nixlore.dev>
In-Reply-To: <332392@nixpkgs.nixlore.dev>
References: <332392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332392/commits/7f02291da006ecebb4f0a438a4a72d03e2d8ca57
X-GitHub-Login: harrys522
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 packages/openmesh-core/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/packages/openmesh-core/default.nix b/packages/openmesh-core/default.nix
index 0536fa50b658..336230e88482 100644
--- a/packages/openmesh-core/default.nix
+++ b/packages/openmesh-core/default.nix
@@ -18,11 +18,12 @@ let
     src = fetchFromGitHub {
       owner = "Openmesh-Network";
       repo = "core";
-      rev = "v${version}";
-      sha256 = "1v23liwbdljbib4rkvfbd3bj0qf4js5p36krqwwiav11vq0ac9a8"; # Unfinished commit
+      rev = "f7eaee0cf13824b4fc0f7f4dccdd6d31db5b5728";
+      sha256 = "050rp4qyy12m7vqhlf7m08srxcrxc6d67l64clral9fc11rfg064"; # Unfinished commit
     };
     
-    vendorHash = lib.fakeHash;
+    #vendorHash = lib.fakeHash;
+    vendorHash = "sha256-DlbPQgYo/pjTAbI1Fxi7atPxRUtWu5rF2tRtCP/XYTs=";
 
     outputs = [ "out" ] ++ bins;
 
