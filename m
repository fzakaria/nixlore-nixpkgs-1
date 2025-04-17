From: "Indrek Ardel" <indrek@ardel.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bitwarden-cli: remove `--commit` from update script
Date: Thu, 17 Apr 2025 15:59:34 +0000
Message-ID: <399511.patch.ee87c8157f6d@nixpkgs.nixlore.dev>
In-Reply-To: <399511@nixpkgs.nixlore.dev>
References: <399511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399511/commits/ee87c8157f6db792919a3ff235bbd7f2b75d4817
X-GitHub-Login: Ingramz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/bitwarden-cli/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/bi/bitwarden-cli/package.nix b/pkgs/by-name/bi/bitwarden-cli/package.nix
index f978f93de241..ad427a5625a8 100644
--- a/pkgs/by-name/bi/bitwarden-cli/package.nix
+++ b/pkgs/by-name/bi/bitwarden-cli/package.nix
@@ -87,7 +87,6 @@ buildNpmPackage rec {
     };
     updateScript = nix-update-script {
       extraArgs = [
-        "--commit"
         "--version=stable"
         "--version-regex=^cli-v(.*)$"
       ];
