From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] forbidden: clean-up inputs
Date: Sat, 05 Oct 2024 11:03:39 +0000
Message-ID: <346643.patch.477b46533ecf@nixpkgs.nixlore.dev>
In-Reply-To: <346643@nixpkgs.nixlore.dev>
References: <346643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346643/commits/477b46533ecf720de871456281a19988ada4cf09
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/forbidden/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/fo/forbidden/package.nix b/pkgs/by-name/fo/forbidden/package.nix
index d65541d2c452..691b38291da4 100644
--- a/pkgs/by-name/fo/forbidden/package.nix
+++ b/pkgs/by-name/fo/forbidden/package.nix
@@ -22,7 +22,6 @@ python3.pkgs.buildPythonApplication rec {
   dependencies = with python3.pkgs; [
     alive-progress
     colorama
-    datetime
     pycurl
     pyjwt
     regex
