From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] forgejo-runner: add adamcstephens as maintainer
Date: Sat, 18 Jan 2025 17:05:55 +0000
Message-ID: <374849.patch.951a0a48f869@nixpkgs.nixlore.dev>
In-Reply-To: <374849@nixpkgs.nixlore.dev>
References: <374849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374849/commits/951a0a48f869086f86d507acb050a01dc54f95ac
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4be9a89a7f2b2f6ac5f39c8ae24ac049288bd4c0)
---
 pkgs/by-name/fo/forgejo-runner/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/fo/forgejo-runner/package.nix b/pkgs/by-name/fo/forgejo-runner/package.nix
index 6878d2c7e0dd..0650610bafcc 100644
--- a/pkgs/by-name/fo/forgejo-runner/package.nix
+++ b/pkgs/by-name/fo/forgejo-runner/package.nix
@@ -43,6 +43,7 @@ buildGoModule rec {
     changelog = "https://code.forgejo.org/forgejo/runner/src/tag/${src.rev}/RELEASE-NOTES.md";
     license = licenses.mit;
     maintainers = with maintainers; [
+      adamcstephens
       kranzes
       emilylange
     ];
