From: "kashu-02" <64694079+kashu-02@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gemini-cli: fmt
Date: Sat, 28 Jun 2025 15:57:01 +0000
Message-ID: <420787.patch.6096b841a7c2@nixpkgs.nixlore.dev>
In-Reply-To: <420787@nixpkgs.nixlore.dev>
References: <420787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420787/commits/6096b841a7c2a224f2d57206be33a46a70932d46
X-GitHub-Login: kashu-02
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/gemini-cli/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ge/gemini-cli/package.nix b/pkgs/by-name/ge/gemini-cli/package.nix
index 574e5e57afd5..7f5ac8afb17b 100644
--- a/pkgs/by-name/ge/gemini-cli/package.nix
+++ b/pkgs/by-name/ge/gemini-cli/package.nix
@@ -57,7 +57,7 @@ buildNpmPackage (finalAttrs: {
     chmod +x "$out/bin/gemini"
   '';
 
-  passthru.updateScript = gitUpdater {};
+  passthru.updateScript = gitUpdater { };
 
   meta = {
     description = "AI agent that brings the power of Gemini directly into your terminal";
