From: "Gordon-BP" <gordynumberone@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] azure-cli-extensions.ssh: init at 2.0.5
Date: Tue, 13 Aug 2024 18:29:09 +0000
Message-ID: <334452.patch.b61aaa74ae54@nixpkgs.nixlore.dev>
In-Reply-To: <334452@nixpkgs.nixlore.dev>
References: <334452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334452/commits/b61aaa74ae549f47c3ba90f5f76e346a2107b2ad
X-GitHub-Login: Gordon-BP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/az/azure-cli/extensions-manual.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/az/azure-cli/extensions-manual.nix b/pkgs/by-name/az/azure-cli/extensions-manual.nix
index d26314e6f6b0..caf2bc59bd9f 100644
--- a/pkgs/by-name/az/azure-cli/extensions-manual.nix
+++ b/pkgs/by-name/az/azure-cli/extensions-manual.nix
@@ -68,7 +68,7 @@
       (with python3Packages; [
         oras
         oschmod
-      ])
+      ]);
     meta.maintainers = with lib.maintainers; [ gordon-bp ];
   };
   storage-preview = mkAzExtension rec {
