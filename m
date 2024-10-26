From: =?utf-8?b?RWxsaWUg4oCoOjM=?= <e3e@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] test
Date: Sat, 26 Oct 2024 14:26:14 +0000
Message-ID: <351450.patch.70dc6ebeb8e5@nixpkgs.nixlore.dev>
In-Reply-To: <351450@nixpkgs.nixlore.dev>
References: <351450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351450/commits/70dc6ebeb8e51e196ccdae704dd2a38dcad6cdf3
X-GitHub-Login: ptrpaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 flake.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/flake.nix b/flake.nix
index 9873c1c94971..7ea1236f4759 100644
--- a/flake.nix
+++ b/flake.nix
@@ -1,7 +1,7 @@
 # Experimental flake interface to Nixpkgs.
 # See https://github.com/NixOS/rfcs/pull/49 for details.
 {
-  description = "A collection of packages for the Nix package manager";
+  description = "A collection of packages for the Nix package manager.";
 
   outputs = { self }:
     let
