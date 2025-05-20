From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mx-takeover: refactor
Date: Tue, 20 May 2025 06:38:41 +0000
Message-ID: <408960.patch.50a802522d90@nixpkgs.nixlore.dev>
In-Reply-To: <408960@nixpkgs.nixlore.dev>
References: <408960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408960/commits/50a802522d904eac8ffc02631b4065b0a2f05526
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 85cd98223fd1907300b506c16572d834b0510505)
---
 pkgs/by-name/mx/mx-takeover/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mx/mx-takeover/package.nix b/pkgs/by-name/mx/mx-takeover/package.nix
index a0df42942b33..8a433ffd8689 100644
--- a/pkgs/by-name/mx/mx-takeover/package.nix
+++ b/pkgs/by-name/mx/mx-takeover/package.nix
@@ -24,10 +24,10 @@ buildGoModule rec {
 
   meta = with lib; {
     description = "Tool to work with DNS MX records";
-    mainProgram = "mx-takeover";
     homepage = "https://github.com/musana/mx-takeover";
-    changelog = "https://github.com/musana/mx-takeover/releases/tag/v${version}";
+    changelog = "https://github.com/musana/mx-takeover/releases/tag/v${src.tag}";
     license = licenses.mit;
     maintainers = with maintainers; [ fab ];
+    mainProgram = "mx-takeover";
   };
 }
