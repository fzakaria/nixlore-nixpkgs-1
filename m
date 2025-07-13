From: "sg-qwt" <115715554+sg-qwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] solaar: add meta.mainProgram
Date: Sun, 13 Jul 2025 18:37:12 +0000
Message-ID: <424878.patch.916374c2def2@nixpkgs.nixlore.dev>
In-Reply-To: <424878@nixpkgs.nixlore.dev>
References: <424878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424878/commits/916374c2def29bc206b373d933e57fd67abe0111
X-GitHub-Login: sg-qwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/solaar/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/so/solaar/package.nix b/pkgs/by-name/so/solaar/package.nix
index 01cac2c422f3..f48f559fd9ee 100644
--- a/pkgs/by-name/so/solaar/package.nix
+++ b/pkgs/by-name/so/solaar/package.nix
@@ -95,6 +95,7 @@ python3Packages.buildPythonApplication rec {
     '';
     homepage = "https://pwr-solaar.github.io/Solaar/";
     license = licenses.gpl2Only;
+    mainProgram = "solaar";
     maintainers = with maintainers; [
       spinus
       ysndr
