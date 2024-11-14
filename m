From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rabbit: relax deps, unbreak
Date: Thu, 14 Nov 2024 03:07:16 +0000
Message-ID: <355804.patch.9a9adc6363b6@nixpkgs.nixlore.dev>
In-Reply-To: <355804@nixpkgs.nixlore.dev>
References: <355804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355804/commits/9a9adc6363b6d986b2cb8d2323168738f73291ab
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/rabbit/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ra/rabbit/package.nix b/pkgs/by-name/ra/rabbit/package.nix
index 7806d49558c8..2d94ea3e5128 100644
--- a/pkgs/by-name/ra/rabbit/package.nix
+++ b/pkgs/by-name/ra/rabbit/package.nix
@@ -20,6 +20,8 @@ python3.pkgs.buildPythonApplication rec {
     "scikit-learn"
     "scipy"
     "tqdm"
+    "pandas"
+    "urllib3"
   ];
 
   build-system = [
