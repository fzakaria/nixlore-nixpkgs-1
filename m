From: "a-kenji" <aks.kenji@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 100/100] hebbot: set meta.mainProgram
Date: Mon, 30 Oct 2023 19:18:37 +0000
Message-ID: <264423.patch.def8bfe0c759@nixpkgs.nixlore.dev>
In-Reply-To: <264423@nixpkgs.nixlore.dev>
References: <264423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264423/commits/def8bfe0c7595fd24a4a44c2c1f08aac973d30a6
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/matrix-hebbot/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/matrix-hebbot/default.nix b/pkgs/servers/matrix-hebbot/default.nix
index 83b1ff007032..59e4ca1b1916 100644
--- a/pkgs/servers/matrix-hebbot/default.nix
+++ b/pkgs/servers/matrix-hebbot/default.nix
@@ -39,6 +39,7 @@ rustPlatform.buildRustPackage rec {
     homepage = "https://github.com/haecker-felix/hebbot";
     changelog = "https://github.com/haecker-felix/hebbot/releases/tag/v${version}";
     license = with licenses; [ agpl3 ];
+    mainProgram = "hebbot";
     maintainers = with maintainers; [ a-kenji ];
   };
 }
