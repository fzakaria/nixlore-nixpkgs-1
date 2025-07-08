From: "Laurent Flaster" <laurentf84@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] Update pkgs/by-name/ge/gemini-cli-nightly/package.nix
Date: Tue, 08 Jul 2025 14:41:07 +0000
Message-ID: <423498.patch.bf24a83a0379@nixpkgs.nixlore.dev>
In-Reply-To: <423498@nixpkgs.nixlore.dev>
References: <423498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423498/commits/bf24a83a03799d8a71bbb373f9473a8c11173fd5
X-GitHub-Login: batou069
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Acid Bong <acidbong@tilde.club>
---
 pkgs/by-name/ge/gemini-cli-nightly/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/ge/gemini-cli-nightly/package.nix b/pkgs/by-name/ge/gemini-cli-nightly/package.nix
index e80089d58ad3..5cd0ea4b9fa1 100644
--- a/pkgs/by-name/ge/gemini-cli-nightly/package.nix
+++ b/pkgs/by-name/ge/gemini-cli-nightly/package.nix
@@ -60,9 +60,6 @@ buildNpmPackage (finalAttrs: {
   '';
 
 
-   postInstall = ''
-     chmod +x "$out/bin/gemini"
-   '';
 
 
    passthru.updateScript = gitUpdater { };
