From: "Sebastian Johansson" <dusty@chcl.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] pappl: remove self from maintainers
Date: Sun, 28 Apr 2024 18:02:24 +0000
Message-ID: <307526.patch.4260e18e67eb@nixpkgs.nixlore.dev>
In-Reply-To: <307526@nixpkgs.nixlore.dev>
References: <307526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307526/commits/4260e18e67eb83fe8e5b0b9210e67f4676591a5d
X-GitHub-Login: ChlorideCull
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/printing/pappl/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/printing/pappl/default.nix b/pkgs/applications/printing/pappl/default.nix
index 821944387eff..b49cc1b43231 100644
--- a/pkgs/applications/printing/pappl/default.nix
+++ b/pkgs/applications/printing/pappl/default.nix
@@ -59,6 +59,6 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/michaelrsweet/pappl";
     license = licenses.asl20;
     platforms = platforms.linux; # should also work for darwin, but requires additional work
-    maintainers = with maintainers; [ jonringer ChlorideCull ];
+    maintainers = with maintainers; [ jonringer ];
   };
 }
