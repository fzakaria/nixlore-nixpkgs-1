From: "MulliganSecurity" <mulligansecurity@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] Update pkgs/by-name/on/onionbalance/package.nix
Date: Tue, 04 Feb 2025 23:28:42 +0000
Message-ID: <379439.patch.b055eda10e92@nixpkgs.nixlore.dev>
In-Reply-To: <379439@nixpkgs.nixlore.dev>
References: <379439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379439/commits/b055eda10e92826f0cb7312ea4f160368b8642b6
X-GitHub-Login: MulliganSecurity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Arne Keller <arne.keller@posteo.de>
---
 pkgs/by-name/on/onionbalance/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/on/onionbalance/package.nix b/pkgs/by-name/on/onionbalance/package.nix
index bb399f49530d..872761bf7f5f 100644
--- a/pkgs/by-name/on/onionbalance/package.nix
+++ b/pkgs/by-name/on/onionbalance/package.nix
@@ -52,7 +52,7 @@ with python312Packages;
     pname = "onionbalance-config";
     version = "0.2.3";
     doCheck = false;
-    format = "pyproject";
+    pyproject = true;
     dontCheckRuntimeDeps = true;
     buildInputs = [ tor ];
     dependencies = with python312Packages; [
