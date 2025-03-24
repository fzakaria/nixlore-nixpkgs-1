From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.weasyprint: adopt with apm
Date: Mon, 24 Mar 2025 17:23:58 +0000
Message-ID: <392788.patch.ba4a513bf309@nixpkgs.nixlore.dev>
In-Reply-To: <392788@nixpkgs.nixlore.dev>
References: <392788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392788/commits/ba4a513bf309858677b84632fea3ed402147a885
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/weasyprint/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/weasyprint/default.nix b/pkgs/development/python-modules/weasyprint/default.nix
index 5e4f75bb2249..dfb40d8b324a 100644
--- a/pkgs/development/python-modules/weasyprint/default.nix
+++ b/pkgs/development/python-modules/weasyprint/default.nix
@@ -106,5 +106,6 @@ buildPythonPackage rec {
     mainProgram = "weasyprint";
     homepage = "https://weasyprint.org/";
     license = licenses.bsd3;
+    maintainers = lib.teams.apm.members;
   };
 }
