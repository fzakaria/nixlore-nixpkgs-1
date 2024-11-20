From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.streamlit: unbreak by relaxing `pillow` version bounds
Date: Wed, 20 Nov 2024 02:58:13 +0000
Message-ID: <357455.patch.64c601a933f9@nixpkgs.nixlore.dev>
In-Reply-To: <357455@nixpkgs.nixlore.dev>
References: <357455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357455/commits/64c601a933f9f4c83afbeb2628dd3981aa7e6a16
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/streamlit/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/streamlit/default.nix b/pkgs/development/python-modules/streamlit/default.nix
index d3862776309a..257507145cd3 100644
--- a/pkgs/development/python-modules/streamlit/default.nix
+++ b/pkgs/development/python-modules/streamlit/default.nix
@@ -49,6 +49,7 @@ buildPythonPackage rec {
 
   pythonRelaxDeps = [
     "packaging"
+    "pillow"
     "tenacity"
   ];
 
