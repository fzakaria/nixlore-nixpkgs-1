From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] fixup! python3Packages.pytestCheckXfailHook: init
Date: Sun, 29 Oct 2023 14:22:01 +0000
Message-ID: <264175.patch.ab5232c258e2@nixpkgs.nixlore.dev>
In-Reply-To: <264175@nixpkgs.nixlore.dev>
References: <264175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264175/commits/ab5232c258e274829975686c3459a97b773d0da3
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/python/hooks/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/python/hooks/default.nix b/pkgs/development/interpreters/python/hooks/default.nix
index 2ca87d62e3a4..1f110252a43b 100644
--- a/pkgs/development/interpreters/python/hooks/default.nix
+++ b/pkgs/development/interpreters/python/hooks/default.nix
@@ -108,7 +108,7 @@ in {
       name = "pytest-check-xfail-hook";
       propagatedBuildInputs = [
         pytestCheckHook
-        pytest-nixpkgs-network-xfail
+        pytest-nixpkgs-xfail-hook
       ];
     } ./pytest-check-xfail-hook.sh) {};
 
