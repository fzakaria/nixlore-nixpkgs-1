From: "Rajwol Chapagain" <99879861+RajwolChapagain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] Remove pythonOlder 3.9
Date: Tue, 24 Jun 2025 16:27:43 +0000
Message-ID: <419611.patch.6b1d9ba3c064@nixpkgs.nixlore.dev>
In-Reply-To: <419611@nixpkgs.nixlore.dev>
References: <419611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419611/commits/6b1d9ba3c064ea1c0e25fda1873993606c416c68
X-GitHub-Login: RajwolChapagain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Acid Bong <acidbong@tilde.club>
---
 pkgs/development/python-modules/google-adk/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/google-adk/default.nix b/pkgs/development/python-modules/google-adk/default.nix
index b70f6dc6e575..d37d58061a3c 100644
--- a/pkgs/development/python-modules/google-adk/default.nix
+++ b/pkgs/development/python-modules/google-adk/default.nix
@@ -48,7 +48,6 @@ buildPythonPackage rec {
   version = "1.4.2";
   pyproject = true;
 
-  disabled = pythonOlder "3.9";
 
   build-system = [
     flit-core
