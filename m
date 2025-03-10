From: "joyfulcat" <matyias13@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/12] minor fix
Date: Mon, 10 Mar 2025 13:07:51 +0000
Message-ID: <388679.patch.5187fe2656b5@nixpkgs.nixlore.dev>
In-Reply-To: <388679@nixpkgs.nixlore.dev>
References: <388679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388679/commits/5187fe2656b58145fa0c27d7cf7cf589ec509a87
X-GitHub-Login: joyfulcat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/waterfox/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/wa/waterfox/default.nix b/pkgs/by-name/wa/waterfox/default.nix
index e4b8988a215f..f7677d5bf944 100644
--- a/pkgs/by-name/wa/waterfox/default.nix
+++ b/pkgs/by-name/wa/waterfox/default.nix
@@ -203,7 +203,7 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.mpl20;
     platforms = [ "x86_64-linux" ];
     maintainers = with lib.maintainers; [
-      # your name here
+      joyfulcat
     ];
   };
 })
