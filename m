From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.recurring-ical-events: unpin x-wr-timezone
Date: Wed, 27 Nov 2024 18:46:28 +0000
Message-ID: <359646.patch.f01de68f50fc@nixpkgs.nixlore.dev>
In-Reply-To: <359646@nixpkgs.nixlore.dev>
References: <359646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359646/commits/f01de68f50fcc16848cc076c6dc4407ffec37408
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/recurring-ical-events/default.nix            | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/recurring-ical-events/default.nix b/pkgs/development/python-modules/recurring-ical-events/default.nix
index 0b4776b0f383..e4e27e15c306 100644
--- a/pkgs/development/python-modules/recurring-ical-events/default.nix
+++ b/pkgs/development/python-modules/recurring-ical-events/default.nix
@@ -31,7 +31,7 @@ buildPythonPackage rec {
 
   build-system = [ setuptools ];
 
-  pythonRelaxDeps = [ "icalendar" ];
+  pythonRelaxDeps = [ "x-wr-timezone" ];
 
   dependencies = [
     icalendar
