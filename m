From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.requests-unixsocket2: 0.4.2 -> 1.0.0
Date: Sun, 20 Apr 2025 21:42:47 +0000
Message-ID: <400395.patch.e74723595f97@nixpkgs.nixlore.dev>
In-Reply-To: <400395@nixpkgs.nixlore.dev>
References: <400395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400395/commits/e74723595f9704124103c96959af179f2e449e8e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/requests-unixsocket2/default.nix           | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/requests-unixsocket2/default.nix b/pkgs/development/python-modules/requests-unixsocket2/default.nix
index 83de0579a020..28366db49974 100644
--- a/pkgs/development/python-modules/requests-unixsocket2/default.nix
+++ b/pkgs/development/python-modules/requests-unixsocket2/default.nix
@@ -14,13 +14,13 @@
 
 buildPythonPackage rec {
   pname = "requests-unixsocket2";
-  version = "0.4.2";
+  version = "1.0.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit version;
     pname = "requests_unixsocket2";
-    hash = "sha256-kpxY7MWYHz0SdmHOueyMduDwjTHFLkSrFGKsDc1VtfU=";
+    hash = "sha256-jGytAyY2lljbkxtMNvA80czLdmjggef7OXK1AKk7tWM=";
   };
 
   nativeBuildInputs = [ pbr ];
