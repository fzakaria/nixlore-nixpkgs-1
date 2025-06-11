From: "bndlfm" <firefliesandlightningbugs@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/12] added fish-ai.nix
Date: Wed, 11 Jun 2025 17:29:04 +0000
Message-ID: <415903.patch.e39149925afd@nixpkgs.nixlore.dev>
In-Reply-To: <415903@nixpkgs.nixlore.dev>
References: <415903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415903/commits/e39149925afd286ab92d27508d2fe7726833cb8a
X-GitHub-Login: bndlfm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/fish/plugins/fish-ai.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/shells/fish/plugins/fish-ai.nix b/pkgs/shells/fish/plugins/fish-ai.nix
index e24d80a7f742..e091b08f7d5a 100644
--- a/pkgs/shells/fish/plugins/fish-ai.nix
+++ b/pkgs/shells/fish/plugins/fish-ai.nix
@@ -43,6 +43,6 @@ buildFishPlugin rec {
     description = " Supercharge your command line with LLMs and get shell scripting assistance in Fish. 💪";
     homepage = "https://github.com/Realiserad/fish-ai";
     license = licenses.mit;
-    maintainers = with maintainers; [ ];
+    maintainers = with maintainers; [ bndlfm ];
   };
 }
