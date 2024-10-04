From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 006/100] zunit: add meta.changelog
Date: Fri, 04 Oct 2024 18:24:04 +0000
Message-ID: <346488.patch.824788779028@nixpkgs.nixlore.dev>
In-Reply-To: <346488@nixpkgs.nixlore.dev>
References: <346488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346488/commits/82478877902812e148b8270229488faec1db4c0e
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zu/zunit/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/zu/zunit/package.nix b/pkgs/by-name/zu/zunit/package.nix
index 72e117a71ac0..501aad737c02 100644
--- a/pkgs/by-name/zu/zunit/package.nix
+++ b/pkgs/by-name/zu/zunit/package.nix
@@ -87,6 +87,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     description = "Powerful testing framework for ZSH projects";
     homepage = "https://zunit.xyz/";
     downloadPage = "https://github.com/zunit-zsh/zunit/releases";
+    changelog = "https://github.com/zunit-zsh/zunit/releases/tag/${finalAttrs.src.rev}";
     license = lib.licenses.mit;
     mainProgram = "zunit";
     inherit (zsh.meta) platforms;
