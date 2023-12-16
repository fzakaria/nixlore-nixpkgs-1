From: "GetPsyched" <priyanshu@getpsyched.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] atlauncher: add meta.sourceProvenance
Date: Sat, 16 Dec 2023 16:24:12 +0000
Message-ID: <274756.patch.984f5cb71dc4@nixpkgs.nixlore.dev>
In-Reply-To: <274756@nixpkgs.nixlore.dev>
References: <274756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274756/commits/984f5cb71dc4285531452a32162677f83cec2a4b
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/at/atlauncher/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/at/atlauncher/package.nix b/pkgs/by-name/at/atlauncher/package.nix
index 37e2ecc44115..f3f0aaa8a33d 100644
--- a/pkgs/by-name/at/atlauncher/package.nix
+++ b/pkgs/by-name/at/atlauncher/package.nix
@@ -55,5 +55,6 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = [ maintainers.getpsyched ];
     platforms = platforms.all;
     mainProgram = "atlauncher";
+    sourceProvenance = [ sourceTypes.binaryBytecode ];
   };
 })
