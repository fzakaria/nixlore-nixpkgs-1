From: "itstarsun" <itstarsun@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ktlint: add meta.mainProgram
Date: Sat, 04 Nov 2023 11:24:15 +0000
Message-ID: <265440.patch.6088b00a14a5@nixpkgs.nixlore.dev>
In-Reply-To: <265440@nixpkgs.nixlore.dev>
References: <265440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265440/commits/6088b00a14a5b831aff9dabe0198759847db7ac3
X-GitHub-Login: itstarsun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/ktlint/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/tools/ktlint/default.nix b/pkgs/development/tools/ktlint/default.nix
index 4c122db6f340..0b64b59467b7 100644
--- a/pkgs/development/tools/ktlint/default.nix
+++ b/pkgs/development/tools/ktlint/default.nix
@@ -29,5 +29,6 @@ stdenv.mkDerivation rec {
     changelog = "https://github.com/pinterest/ktlint/blob/master/CHANGELOG.md";
     maintainers = with maintainers; [ tadfisher SubhrajyotiSen ];
     sourceProvenance = with sourceTypes; [ binaryBytecode ];
+    mainProgram = "ktlint";
   };
 }
