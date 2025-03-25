From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] ucc: add homepage
Date: Tue, 25 Mar 2025 10:30:08 +0000
Message-ID: <393043.patch.f789e80ec212@nixpkgs.nixlore.dev>
In-Reply-To: <393043@nixpkgs.nixlore.dev>
References: <393043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393043/commits/f789e80ec212591b69c755f5dcab5a3b8f0932a3
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/uc/ucc/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/uc/ucc/package.nix b/pkgs/by-name/uc/ucc/package.nix
index 72ed49bf5181..79930ce764f4 100644
--- a/pkgs/by-name/uc/ucc/package.nix
+++ b/pkgs/by-name/uc/ucc/package.nix
@@ -112,6 +112,7 @@ effectiveStdenv.mkDerivation (finalAttrs: {
 
   meta = with lib; {
     description = "Collective communication operations API";
+    homepage = "https://openucx.github.io/ucc/";
     mainProgram = "ucc_info";
     license = licenses.bsd3;
     maintainers = [ maintainers.markuskowa ];
