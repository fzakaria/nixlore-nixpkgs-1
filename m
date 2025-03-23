From: "Marie Ramlow" <me@nycode.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] valkey: remove rucadi from maintainers
Date: Sun, 23 Mar 2025 17:11:36 +0000
Message-ID: <392451.patch.34a64a80c3ce@nixpkgs.nixlore.dev>
In-Reply-To: <392451@nixpkgs.nixlore.dev>
References: <392451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392451/commits/34a64a80c3ce67ce990f92cd466b43f731e25cb4
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They no longer wish to be a maintainer for valkey.
See https://github.com/NixOS/nixpkgs/issues/387010#issuecomment-2746214648
---
 pkgs/by-name/va/valkey/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/va/valkey/package.nix b/pkgs/by-name/va/valkey/package.nix
index 463cec95f523..bca8fa9c5302 100644
--- a/pkgs/by-name/va/valkey/package.nix
+++ b/pkgs/by-name/va/valkey/package.nix
@@ -100,7 +100,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "High-performance data structure server that primarily serves key/value workloads";
     license = licenses.bsd3;
     platforms = platforms.all;
-    maintainers = with maintainers; [ rucadi ];
+    maintainers = with maintainers; [ ];
     changelog = "https://github.com/valkey-io/valkey/releases/tag/${finalAttrs.version}";
     mainProgram = "valkey-cli";
   };
