From: "pinkcreeper100" <35699052+pinkcreeper100@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] findex: orphan package
Date: Fri, 07 Jun 2024 14:58:30 +0000
Message-ID: <318028.patch.99c850c5f012@nixpkgs.nixlore.dev>
In-Reply-To: <318028@nixpkgs.nixlore.dev>
References: <318028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318028/commits/99c850c5f0127603a204886b0a0beea5cb5bbcf6
X-GitHub-Login: aquifolly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/findex/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/findex/default.nix b/pkgs/applications/misc/findex/default.nix
index 679b94ea0db9..891ac664149f 100644
--- a/pkgs/applications/misc/findex/default.nix
+++ b/pkgs/applications/misc/findex/default.nix
@@ -39,6 +39,6 @@ rustPlatform.buildRustPackage rec {
     homepage = "https://github.com/mdgaziur/findex";
     license = licenses.gpl3Only;
     platforms = platforms.linux;
-    maintainers = [ maintainers.pinkcreeper100 ];
+    maintainers = [];
   };
 }
