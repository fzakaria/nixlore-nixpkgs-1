From: "Kat Inskip" <kat@inskip.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/19] python3Packages.cpycppyy: remove commented hash line
Date: Tue, 28 Jan 2025 10:32:43 +0000
Message-ID: <377524.patch.cfcba3db7ea6@nixpkgs.nixlore.dev>
In-Reply-To: <377524@nixpkgs.nixlore.dev>
References: <377524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377524/commits/cfcba3db7ea6a1bdf259fb7f85de8583a6dcadef
X-GitHub-Login: kittywitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cpycppyy/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/cpycppyy/default.nix b/pkgs/development/python-modules/cpycppyy/default.nix
index 6d52f2c6c894..dd406960d06d 100644
--- a/pkgs/development/python-modules/cpycppyy/default.nix
+++ b/pkgs/development/python-modules/cpycppyy/default.nix
@@ -22,7 +22,6 @@ buildPythonPackage rec {
     repo = pname;
     # Uncomment and replace rev & hash lines when a new release occurs within CPyCppyy.
     #tag = "CPyCppyy-${version}";
-    #hash = "sha256-9y0BHYMQyKUC3JTlozSv167rA2hN2IP2J0a1e/1en0o=";
     rev = "8bd9d9e10d658a33294a4ba9b2251bf1f9223469";
     hash = "sha256-IEwdJSXG6diz7j2N7WQys5na7+xj1CYu7J3FCkW9/AQ=";
   };
