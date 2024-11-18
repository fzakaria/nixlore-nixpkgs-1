From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixVersions.nix_2_25: init at 2.25.2
Date: Mon, 18 Nov 2024 15:06:12 +0000
Message-ID: <356984.patch.88f8d8cb7bb0@nixpkgs.nixlore.dev>
In-Reply-To: <356984@nixpkgs.nixlore.dev>
References: <356984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356984/commits/88f8d8cb7bb0f8480da41e2b465b1505a5ad214e
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 10a35620c9a348a87af60316f17ede79fa55a84a)
---
 pkgs/tools/package-management/nix/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
index 22cb06f0a03d..ad9892ab0ebf 100644
--- a/pkgs/tools/package-management/nix/default.nix
+++ b/pkgs/tools/package-management/nix/default.nix
@@ -215,6 +215,12 @@ in lib.makeExtensible (self: ({
     self_attribute_name = "nix_2_24";
   };
 
+  nix_2_25 = common {
+    version = "2.25.2";
+    hash = "sha256-MZNpb4awWHXU+kGmH58VUB7M9l6UVo33riuQLTbMh4E=";
+    self_attribute_name = "nix_2_25";
+  };
+
   git = common rec {
     version = "2.25.0";
     suffix = "pre20241101_${lib.substring 0 8 src.rev}";
