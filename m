From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mcdreforged: add missed pyproject
Date: Mon, 10 Jun 2024 00:14:41 +0000
Message-ID: <318653.patch.a27175d2e1e3@nixpkgs.nixlore.dev>
In-Reply-To: <318653@nixpkgs.nixlore.dev>
References: <318653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318653/commits/a27175d2e1e3ee780f7b07c9046a784c0db9338f
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mc/mcdreforged/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/mc/mcdreforged/package.nix b/pkgs/by-name/mc/mcdreforged/package.nix
index 94dae99cedbb..86a03bdc1f96 100644
--- a/pkgs/by-name/mc/mcdreforged/package.nix
+++ b/pkgs/by-name/mc/mcdreforged/package.nix
@@ -9,6 +9,7 @@
 python3.pkgs.buildPythonApplication rec {
   pname = "mcdreforged";
   version = "2.12.3";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Fallen-Breath";
