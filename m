From: "Thibaut" <thibaut2saivre@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update proxy-py github source hash
Date: Tue, 29 Oct 2024 11:18:41 +0000
Message-ID: <352087.patch.5c1effd08f77@nixpkgs.nixlore.dev>
In-Reply-To: <352087@nixpkgs.nixlore.dev>
References: <352087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352087/commits/5c1effd08f77322c69e07c307ff391ea4a706cd1
X-GitHub-Login: GnRlLeclerc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/proxy-py/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/proxy-py/default.nix b/pkgs/development/python-modules/proxy-py/default.nix
index 4679e894e008..6cd6e47fa38d 100644
--- a/pkgs/development/python-modules/proxy-py/default.nix
+++ b/pkgs/development/python-modules/proxy-py/default.nix
@@ -32,7 +32,7 @@ buildPythonPackage rec {
     owner = "abhinavsingh";
     repo = "proxy.py";
     rev = "refs/tags/v${version}";
-    hash = "sha256-pn4YYGntG9C8mhECb7PYgN5wwicdlPcZu6Xn2M3iIKA=";
+    hash = "sha256-icFYpuPF76imPxsRcbqvC03pHdGga2GUwvKqbeWg3+E=";
   };
 
   postPatch = ''
