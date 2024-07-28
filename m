From: "pinage404" <pinage404@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] vscode-runner: package is built from source
Date: Sun, 28 Jul 2024 14:18:25 +0000
Message-ID: <330659.patch.ca51eec93ec9@nixpkgs.nixlore.dev>
In-Reply-To: <330659@nixpkgs.nixlore.dev>
References: <330659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330659/commits/ca51eec93ec9b7f893d2bf48a3f14ef6c2b56c4c
X-GitHub-Login: pinage404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vs/vscode-runner/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/vs/vscode-runner/package.nix b/pkgs/by-name/vs/vscode-runner/package.nix
index 795235a673f7..24a3a23826f2 100644
--- a/pkgs/by-name/vs/vscode-runner/package.nix
+++ b/pkgs/by-name/vs/vscode-runner/package.nix
@@ -47,6 +47,7 @@ buildDartApplication {
     homepage = "https://github.com/Merrit/vscode-runner";
     changelog = "https://github.com/Merrit/vscode-runner/blob/${src.rev}/CHANGELOG.md";
     license = lib.licenses.gpl3Only;
+    sourceProvenance = [ lib.sourceTypes.fromSource ];
     maintainers = [ lib.maintainers.pinage404 ];
     mainProgram = "vscode_runner";
     inherit (kdePackages.krunner.meta) platforms;
