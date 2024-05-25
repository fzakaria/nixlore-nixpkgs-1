From: "Robin Gloster" <mail@glob.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] snx-rs: fix license
Date: Sat, 25 May 2024 10:45:53 +0000
Message-ID: <314550.patch.fd87dea36de9@nixpkgs.nixlore.dev>
In-Reply-To: <314550@nixpkgs.nixlore.dev>
References: <314550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314550/commits/fd87dea36de95a7831984473c5316a3f29144a7e
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sn/snx-rs/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sn/snx-rs/package.nix b/pkgs/by-name/sn/snx-rs/package.nix
index e14df3836d0a..65bf8ee2d104 100644
--- a/pkgs/by-name/sn/snx-rs/package.nix
+++ b/pkgs/by-name/sn/snx-rs/package.nix
@@ -27,7 +27,7 @@ rustPlatform.buildRustPackage {
   meta = {
     description = "Open source Linux client for Checkpoint VPN tunnels";
     homepage = "https://github.com/ancwrd1/snx-rs";
-    license = lib.licenses.agplv3;
+    license = lib.licenses.agpl3Plus;
     maintainers = [ lib.maintainers.lheckemann ];
   };
 }
