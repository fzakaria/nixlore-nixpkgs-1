From: "Cole Mickens" <cole.mickens@determinate.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixVersions.nix_2_15: 2.15.2 -> 2.15.3
Date: Fri, 20 Oct 2023 08:37:30 +0000
Message-ID: <262234.patch.5001944ed7a4@nixpkgs.nixlore.dev>
In-Reply-To: <262234@nixpkgs.nixlore.dev>
References: <262234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262234/commits/5001944ed7a4c764fe131cda6e57de48f70f8d68
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/nix/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
index 9d03c35c1eb5..acff12e5d49c 100644
--- a/pkgs/tools/package-management/nix/default.nix
+++ b/pkgs/tools/package-management/nix/default.nix
@@ -167,8 +167,8 @@ in lib.makeExtensible (self: ({
   };
 
   nix_2_15 = common {
-    version = "2.15.2";
-    hash = "sha256-0BxVsvp4JfliYu4EdpZ/zPYOt9Qn5w9Ix5r0sagZZ7o=";
+    version = "2.15.3";
+    hash = "sha256-sfFXbjC5iIdSAbctZIuFozxX0uux/KFBNr9oh33xINs=";
   };
 
   nix_2_16 = common {
