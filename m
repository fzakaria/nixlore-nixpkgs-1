From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] nixos-rebuild-ng: add pytest-mock
Date: Thu, 13 Feb 2025 19:35:14 +0000
Message-ID: <381842.patch.8efe14c0245a@nixpkgs.nixlore.dev>
In-Reply-To: <381842@nixpkgs.nixlore.dev>
References: <381842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381842/commits/8efe14c0245a86777a48bf64d27dba3606015237
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nixos-rebuild-ng/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/package.nix b/pkgs/by-name/ni/nixos-rebuild-ng/package.nix
index df33313193fe..02e140fcc0a6 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/package.nix
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/package.nix
@@ -89,6 +89,7 @@ python3Packages.buildPythonApplication rec {
         ps: with ps; [
           mypy
           pytest
+          pytest-mock
           ruff
         ]
       );
