From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] modelscan: relax rich
Date: Sat, 19 Apr 2025 11:52:12 +0000
Message-ID: <400055.patch.824afa7ff24c@nixpkgs.nixlore.dev>
In-Reply-To: <400055@nixpkgs.nixlore.dev>
References: <400055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400055/commits/824afa7ff24c7cb1529fb871e75841d219b0a29b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/modelscan/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/mo/modelscan/package.nix b/pkgs/by-name/mo/modelscan/package.nix
index eb746ead7b83..1a7b96927377 100644
--- a/pkgs/by-name/mo/modelscan/package.nix
+++ b/pkgs/by-name/mo/modelscan/package.nix
@@ -16,6 +16,8 @@ python3.pkgs.buildPythonApplication rec {
     hash = "sha256-8VupkPiHebVtOqMdtkBflAI1zPRdDSvHCEq3ghjASaE=";
   };
 
+  pythonRelaxDeps = [ "rich" ];
+
   build-system = with python3.pkgs; [
     poetry-core
     poetry-dynamic-versioning
