From: "Davis Davalos-DeLosh" <davis.davalos.delosh@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Apply suggestions from code review
Date: Fri, 08 Dec 2023 21:01:19 +0000
Message-ID: <272989.patch.c05edb05f95b@nixpkgs.nixlore.dev>
In-Reply-To: <272989@nixpkgs.nixlore.dev>
References: <272989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272989/commits/c05edb05f95bd5ae7672c49d8b9f7781081ca4de
X-GitHub-Login: Programmerino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: h7x4 <h7x4@nani.wtf>
---
 pkgs/by-name/ob/obsidian-export/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ob/obsidian-export/package.nix b/pkgs/by-name/ob/obsidian-export/package.nix
index 5bb8b3123d4b..de3013c5097e 100644
--- a/pkgs/by-name/ob/obsidian-export/package.nix
+++ b/pkgs/by-name/ob/obsidian-export/package.nix
@@ -16,8 +16,10 @@ rustPlatform.buildRustPackage rec {
   meta = with lib; {
     description = "Rust library and CLI to export an Obsidian vault to regular Markdown";
     homepage = "https://github.com/zoni/${pname}";
+    changelog = "https://github.com/zoni/obsidian-export/blob/main/CHANGELOG.md";
     license = licenses.bsd2Patent;
     platforms = platforms.linux;
     maintainers = with maintainers; [ programmerino ];
+    mainProgram = "obsidian-export";
   };
 }
