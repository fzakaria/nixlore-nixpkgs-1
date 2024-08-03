From: "Bruno Bigras" <bigras.bruno@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacsPackages.copilot: add aarch64-linux to copilot.el
Date: Sat, 03 Aug 2024 21:26:02 +0000
Message-ID: <332079.patch.bcbd1535e715@nixpkgs.nixlore.dev>
In-Reply-To: <332079@nixpkgs.nixlore.dev>
References: <332079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332079/commits/bcbd1535e715a50e2813f48126279eb30f4aa86b
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emacs/elisp-packages/manual-packages/copilot/package.nix     | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/copilot/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/copilot/package.nix
index e56d39aa2ce0..2225dff0872d 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/copilot/package.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/copilot/package.nix
@@ -37,6 +37,7 @@ melpaBuild {
     maintainers = with lib.maintainers; [ bbigras ];
     platforms = [
       "aarch64-darwin"
+      "aarch64-linux"
       "x86_64-darwin"
       "x86_64-linux"
       "x86_64-windows"
