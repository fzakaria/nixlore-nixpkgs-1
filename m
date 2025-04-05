From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jujutsu: mark as vulnerable
Date: Sat, 05 Apr 2025 05:53:03 +0000
Message-ID: <396212.patch.906e39da3f5e@nixpkgs.nixlore.dev>
In-Reply-To: <396212@nixpkgs.nixlore.dev>
References: <396212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396212/commits/906e39da3f5efd07cd5d532123b90aface2662c5
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ju/jujutsu/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ju/jujutsu/package.nix b/pkgs/by-name/ju/jujutsu/package.nix
index 7c9d024cecd3..c84e8ea32d45 100644
--- a/pkgs/by-name/ju/jujutsu/package.nix
+++ b/pkgs/by-name/ju/jujutsu/package.nix
@@ -128,5 +128,8 @@ rustPlatform.buildRustPackage {
       bbigras
     ];
     mainProgram = "jj";
+    knownVulnerabilities = [
+      "GHSA-794x-2rpg-rfgr – consider using Jujutsu from 25.05/unstable"
+    ];
   };
 }
