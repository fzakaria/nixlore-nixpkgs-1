From: "BlockListed" <44610569+BlockListed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] printrun: add platformdirs dependency
Date: Wed, 28 May 2025 20:26:55 +0000
Message-ID: <411882.patch.d1d8aedb4598@nixpkgs.nixlore.dev>
In-Reply-To: <411882@nixpkgs.nixlore.dev>
References: <411882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411882/commits/d1d8aedb459852446943c6d75a5e7e72cb454b8b
X-GitHub-Login: BlockListed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/printrun/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/pr/printrun/package.nix b/pkgs/by-name/pr/printrun/package.nix
index dffe40707e5b..7962606dd906 100644
--- a/pkgs/by-name/pr/printrun/package.nix
+++ b/pkgs/by-name/pr/printrun/package.nix
@@ -34,6 +34,7 @@ python3Packages.buildPythonApplication rec {
 
   propagatedBuildInputs = with python3Packages; [
     appdirs
+    platformdirs
     cython
     dbus-python
     numpy
