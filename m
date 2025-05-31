From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] fixup! python313Packages.minikerberos-bad: init at 0.4.4
Date: Sat, 31 May 2025 21:19:12 +0000
Message-ID: <412764.patch.bfdcbdb6536d@nixpkgs.nixlore.dev>
In-Reply-To: <412764@nixpkgs.nixlore.dev>
References: <412764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412764/commits/bfdcbdb6536d18d3b01f57ce1d3028b218ec9776
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/minikerberos-bad/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/minikerberos-bad/default.nix b/pkgs/development/python-modules/minikerberos-bad/default.nix
index eac7c4251eac..c018ff09a170 100644
--- a/pkgs/development/python-modules/minikerberos-bad/default.nix
+++ b/pkgs/development/python-modules/minikerberos-bad/default.nix
@@ -22,7 +22,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "CravateRouge";
     repo = "minikerberos-bAD";
-    rev = version;
+    tag = version;
     hash = "sha256-pnIn7UOpnCke6voFvOwcONXDd9i/di1lE/57vkg0/0w=";
   };
 
