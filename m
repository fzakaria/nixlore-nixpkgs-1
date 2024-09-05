From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/16] jujutsu: add bbigras to maintainers
Date: Thu, 05 Sep 2024 03:25:18 +0000
Message-ID: <339702.patch.e2cf429ed63c@nixpkgs.nixlore.dev>
In-Reply-To: <339702@nixpkgs.nixlore.dev>
References: <339702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339702/commits/e2cf429ed63c6a105c5a40224a2fcb6f50ae6199
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ju/jujutsu/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ju/jujutsu/package.nix b/pkgs/by-name/ju/jujutsu/package.nix
index 200f47fc18b2..dc21d2fabc88 100644
--- a/pkgs/by-name/ju/jujutsu/package.nix
+++ b/pkgs/by-name/ju/jujutsu/package.nix
@@ -117,6 +117,7 @@ rustPlatform.buildRustPackage {
       _0x4A6F
       thoughtpolice
       emily
+      bbigras
     ];
     mainProgram = "jj";
   };
