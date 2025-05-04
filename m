From: "Morgan Helton" <mhelton@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.atlassian-python-api: modernize
Date: Sun, 04 May 2025 13:25:36 +0000
Message-ID: <404118.patch.55963bf96c43@nixpkgs.nixlore.dev>
In-Reply-To: <404118@nixpkgs.nixlore.dev>
References: <404118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404118/commits/55963bf96c43917538418ce53ee25214677b4142
X-GitHub-Login: devusb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/atlassian-python-api/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/atlassian-python-api/default.nix b/pkgs/development/python-modules/atlassian-python-api/default.nix
index c9bc2f65a692..a59a996f52ee 100644
--- a/pkgs/development/python-modules/atlassian-python-api/default.nix
+++ b/pkgs/development/python-modules/atlassian-python-api/default.nix
@@ -29,7 +29,7 @@ buildPythonPackage rec {
     hash = "sha256-m8B6t9tTlef8cdsh/wnsc0iyNLsB0RYjUhq/bA9MeII=";
   };
 
-  propagatedBuildInputs = [
+  dependencies = [
     beautifulsoup4
     deprecated
     jmespath
