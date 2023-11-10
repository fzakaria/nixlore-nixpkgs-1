From: "itstarsun" <itstarsun@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] protolint: add meta.mainProgram
Date: Fri, 10 Nov 2023 12:04:45 +0000
Message-ID: <266654.patch.508a3afb43e8@nixpkgs.nixlore.dev>
In-Reply-To: <266654@nixpkgs.nixlore.dev>
References: <266654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266654/commits/508a3afb43e8b9f79d4d6b4ae507bd5533add5ce
X-GitHub-Login: itstarsun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/protolint/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/tools/protolint/default.nix b/pkgs/development/tools/protolint/default.nix
index 47bdd5530e7a..69fcacb4bc15 100644
--- a/pkgs/development/tools/protolint/default.nix
+++ b/pkgs/development/tools/protolint/default.nix
@@ -35,5 +35,6 @@ buildGoModule rec {
     license = licenses.mit;
     platforms = platforms.all;
     maintainers = [ maintainers.zane ];
+    mainProgram = "protolint";
   };
 }
