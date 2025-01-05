From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/18] transifex-cli: update homepage
Date: Sun, 05 Jan 2025 18:12:21 +0000
Message-ID: <371209.patch.d4e33cb80732@nixpkgs.nixlore.dev>
In-Reply-To: <371209@nixpkgs.nixlore.dev>
References: <371209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371209/commits/d4e33cb80732510f4a262f621616c920a0cf6d87
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/transifex-cli/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/tr/transifex-cli/package.nix b/pkgs/by-name/tr/transifex-cli/package.nix
index a4551be0f8c6..0a46be3e71b3 100644
--- a/pkgs/by-name/tr/transifex-cli/package.nix
+++ b/pkgs/by-name/tr/transifex-cli/package.nix
@@ -32,7 +32,7 @@ buildGoModule rec {
 
   meta = with lib; {
     description = "Transifex command-line client";
-    homepage = "https://github.com/transifex/transifex-cli";
+    homepage = "https://github.com/transifex/cli";
     license = licenses.asl20;
     maintainers = with maintainers; [ thornycrackers ];
     mainProgram = "tx";
