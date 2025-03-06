From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/12] minutor: avoid using finalAttrs.pname
Date: Thu, 06 Mar 2025 20:52:07 +0000
Message-ID: <387725.patch.5747644628c6@nixpkgs.nixlore.dev>
In-Reply-To: <387725@nixpkgs.nixlore.dev>
References: <387725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387725/commits/5747644628c6744bb51f70197449510506a0d052
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/minutor/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/mi/minutor/package.nix b/pkgs/by-name/mi/minutor/package.nix
index e04e2504a22f..1a49394b8721 100644
--- a/pkgs/by-name/mi/minutor/package.nix
+++ b/pkgs/by-name/mi/minutor/package.nix
@@ -12,7 +12,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchFromGitHub {
     owner = "mrkite";
-    repo = finalAttrs.pname;
+    repo = "minutor";
     tag = finalAttrs.version;
     sha256 = "0ldjnrk429ywf8cxdpjkam5k73s6fq7lvksandfn3xn7gl9np5rk";
   };
