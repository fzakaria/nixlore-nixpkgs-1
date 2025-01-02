From: "Leonardo Romor" <leonardo.romor@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] bant: fixed hash post-buildBazelPackage fix.
Date: Thu, 02 Jan 2025 13:48:17 +0000
Message-ID: <370242.patch.e0ae3c261617@nixpkgs.nixlore.dev>
In-Reply-To: <370242@nixpkgs.nixlore.dev>
References: <370242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370242/commits/e0ae3c2616172b3ffb6ee591ef0bddbb640b969a
X-GitHub-Login: lromor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/bant/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ba/bant/package.nix b/pkgs/by-name/ba/bant/package.nix
index daad4e7b0b2d..c91652b47cd1 100644
--- a/pkgs/by-name/ba/bant/package.nix
+++ b/pkgs/by-name/ba/bant/package.nix
@@ -40,8 +40,8 @@ buildBazelPackage rec {
   fetchAttrs = {
     hash =
       {
-        aarch64-linux = "sha256-8pLgn67kwVNdqhUXYsdi7OsArCZZmW55UPzUBlIyBbk=";
-        x86_64-linux = "sha256-dUNdvSJA3SlIIRWmhaq3Hu0+84mBBhxbU/eBDXIv/iI=";
+        aarch64-linux = "sha256-M6LMaqPli71YvJS/4iwvowCyVaf+qe8WSICR3CgdU34=";
+        x86_64-linux = "sha256-iBxAzbSriYkkgDDkSjSSSVeWGBygxKAfruh8T5drUFw=";
       }
       .${system} or (throw "No hash for system: ${system}");
   };
