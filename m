From: "Vinicius Provenzano" <vinicius@provenzano.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/21] force linux x86_64
Date: Sun, 15 Oct 2023 13:38:43 +0000
Message-ID: <261218.patch.aebb76f99c1f@nixpkgs.nixlore.dev>
In-Reply-To: <261218@nixpkgs.nixlore.dev>
References: <261218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261218/commits/aebb76f99c1f55e8165d88e8c015e898c3dd44ae
X-GitHub-Login: nodupe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/comictagger/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/co/comictagger/package.nix b/pkgs/by-name/co/comictagger/package.nix
index 9ea21acb24c9..bd80f8f36e5c 100644
--- a/pkgs/by-name/co/comictagger/package.nix
+++ b/pkgs/by-name/co/comictagger/package.nix
@@ -6,6 +6,7 @@ python3.pkgs.buildPythonApplication rec {
   #  version = "1.6-alpha.8";
   format = "pyproject";
   version = "1.5.5";
+  dists = "x86_64-linux";
 
   src = fetchgit {
     url = "https://github.com/comictagger/comictagger.git";
