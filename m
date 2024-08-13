From: "Mohammadreza Hendiani" <man2dev@fedoraproject.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update package.nix
Date: Tue, 13 Aug 2024 18:25:31 +0000
Message-ID: <334451.patch.20bc46a5c723@nixpkgs.nixlore.dev>
In-Reply-To: <334451@nixpkgs.nixlore.dev>
References: <334451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334451/commits/20bc46a5c72381b1d0ae5261ef74c9661e08b26f
X-GitHub-Login: Man2Dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

updated description based on upstream
---
 pkgs/by-name/ll/llama-cpp/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ll/llama-cpp/package.nix b/pkgs/by-name/ll/llama-cpp/package.nix
index 1d2e171c3025..e69ce68a2884 100644
--- a/pkgs/by-name/ll/llama-cpp/package.nix
+++ b/pkgs/by-name/ll/llama-cpp/package.nix
@@ -156,7 +156,7 @@ effectiveStdenv.mkDerivation (finalAttrs: {
   };
 
   meta = with lib; {
-    description = "Port of Facebook's LLaMA model in C/C++";
+    description = "LLM inference in C/C++";
     homepage = "https://github.com/ggerganov/llama.cpp/";
     license = licenses.mit;
     mainProgram = "llama";
