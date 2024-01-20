From: "Gabriella Gonzalez" <GenuineGabriella@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/21] Remove unused `pkgsNative`
Date: Sat, 20 Jan 2024 19:31:19 +0000
Message-ID: <282401.patch.ba4e0dd6a105@nixpkgs.nixlore.dev>
In-Reply-To: <282401@nixpkgs.nixlore.dev>
References: <282401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282401/commits/ba4e0dd6a1056e0139fa849ba5068716868c80a2
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/testing/nodes.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/lib/testing/nodes.nix b/nixos/lib/testing/nodes.nix
index eb9bf27cd8ba..b2ffeeaa9e00 100644
--- a/nixos/lib/testing/nodes.nix
+++ b/nixos/lib/testing/nodes.nix
@@ -14,7 +14,7 @@ let
     types
     ;
 
-  inherit (hostPkgs) hostPlatform pkgsNative;
+  inherit (hostPkgs) hostPlatform;
 
   guestSystem =
     if hostPlatform.isLinux
