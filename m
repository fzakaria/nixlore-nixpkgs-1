From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/16] jujutsu: add emily to maintainers
Date: Thu, 05 Sep 2024 03:25:17 +0000
Message-ID: <339702.patch.ddae04e97ac3@nixpkgs.nixlore.dev>
In-Reply-To: <339702@nixpkgs.nixlore.dev>
References: <339702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339702/commits/ddae04e97ac3a1700eab9c2bae010b2e50730110
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ju/jujutsu/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ju/jujutsu/package.nix b/pkgs/by-name/ju/jujutsu/package.nix
index 5069165eddfa..200f47fc18b2 100644
--- a/pkgs/by-name/ju/jujutsu/package.nix
+++ b/pkgs/by-name/ju/jujutsu/package.nix
@@ -116,6 +116,7 @@ rustPlatform.buildRustPackage {
     maintainers = with lib.maintainers; [
       _0x4A6F
       thoughtpolice
+      emily
     ];
     mainProgram = "jj";
   };
