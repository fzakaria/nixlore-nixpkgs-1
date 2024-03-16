From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.paddlepaddle: mark as sourceProvenance binaryNativeCode
Date: Sat, 16 Mar 2024 23:58:52 +0000
Message-ID: <296529.patch.56f9b491a7e0@nixpkgs.nixlore.dev>
In-Reply-To: <296529@nixpkgs.nixlore.dev>
References: <296529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296529/commits/56f9b491a7e0bd0cda15011597a6c6911adff168
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/paddlepaddle/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/paddlepaddle/default.nix b/pkgs/development/python-modules/paddlepaddle/default.nix
index f807bf7aca52..a4f5d7b09515 100644
--- a/pkgs/development/python-modules/paddlepaddle/default.nix
+++ b/pkgs/development/python-modules/paddlepaddle/default.nix
@@ -123,5 +123,6 @@ buildPythonPackage {
       "x86_64-darwin"
       "aarch64-darwin"
     ];
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
   };
 }
