From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] materialgram: 5.6.1.1 -> 5.7.0.1
Date: Sun, 03 Nov 2024 22:45:33 +0000
Message-ID: <353524.patch.9c2c41cdabfe@nixpkgs.nixlore.dev>
In-Reply-To: <353524@nixpkgs.nixlore.dev>
References: <353524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353524/commits/9c2c41cdabfe89423b326bb62ceda15749a4c9b0
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/kukuruzka165/materialgram/compare/refs/tags/v5.6.1.1...v5.7.0.1

Changelog: https://github.com/kukuruzka165/materialgram/releases/tag/v5.7.0.1
---
 pkgs/by-name/ma/materialgram/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/materialgram/package.nix b/pkgs/by-name/ma/materialgram/package.nix
index 61af575588b4..4c4a24348cd1 100644
--- a/pkgs/by-name/ma/materialgram/package.nix
+++ b/pkgs/by-name/ma/materialgram/package.nix
@@ -9,13 +9,13 @@ telegram-desktop.override {
   unwrapped = telegram-desktop.unwrapped.overrideAttrs (
     finalAttrs: previousAttrs: {
       pname = "materialgram-unwrapped";
-      version = "5.6.1.1";
+      version = "5.7.0.1";
 
       src = fetchFromGitHub {
         owner = "kukuruzka165";
         repo = "materialgram";
         rev = "refs/tags/v${finalAttrs.version}";
-        hash = "sha256-e2ZLUooPMs0qB97BDyCiOUeD7cc+MuF5of65mEeJr04=";
+        hash = "sha256-YdLUwXMATla64KSYnXLXwLl0KktNoB/IuHIIY44R1VY=";
         fetchSubmodules = true;
       };
 
