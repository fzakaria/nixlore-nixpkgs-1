From: "Thibaut Smith" <thibaut.smith@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nagstamon: add maintainer videl
Date: Wed, 09 Jul 2025 15:25:41 +0000
Message-ID: <423811.patch.58ac548447ef@nixpkgs.nixlore.dev>
In-Reply-To: <423811@nixpkgs.nixlore.dev>
References: <423811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423811/commits/58ac548447efe078456d65059185bc2828b6a0af
X-GitHub-Login: Videl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/na/nagstamon/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/na/nagstamon/package.nix b/pkgs/by-name/na/nagstamon/package.nix
index 4e0bb61499c3..b4ac92c88125 100644
--- a/pkgs/by-name/na/nagstamon/package.nix
+++ b/pkgs/by-name/na/nagstamon/package.nix
@@ -61,6 +61,7 @@ python3Packages.buildPythonApplication rec {
     maintainers = with lib.maintainers; [
       pSub
       liberodark
+      videl
     ];
     mainProgram = "nagstamon.py";
     # NameError: name 'bdist_rpm_options' is not defined. Did you mean: 'bdist_mac_options'?
