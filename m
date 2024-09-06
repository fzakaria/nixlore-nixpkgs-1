From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/release-small: actually remove minimal installer ISOs
Date: Fri, 06 Sep 2024 08:07:25 +0000
Message-ID: <340018.patch.616b34597ae2@nixpkgs.nixlore.dev>
In-Reply-To: <340018@nixpkgs.nixlore.dev>
References: <340018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340018/commits/616b34597ae2ebc2bace5b72d59a37015cdaa8f0
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes: 862911fd227110e16739fe5cebe710cb29d28942
---
 nixos/release-small.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/release-small.nix b/nixos/release-small.nix
index 3a1ebd5e7c88..ed205664a855 100644
--- a/nixos/release-small.nix
+++ b/nixos/release-small.nix
@@ -32,7 +32,7 @@ let
 in rec {
 
   nixos = {
-    inherit (nixos') channel manual options iso_minimal dummy;
+    inherit (nixos') channel manual options dummy;
     tests = {
       inherit (nixos'.tests)
         acme
