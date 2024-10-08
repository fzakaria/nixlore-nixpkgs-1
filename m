From: "Toast" <39011842+toast003@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] adjustor: 3.5.2 -> 3.6.0
Date: Tue, 08 Oct 2024 12:28:29 +0000
Message-ID: <347279.patch.95de5a44b4a6@nixpkgs.nixlore.dev>
In-Reply-To: <347279@nixpkgs.nixlore.dev>
References: <347279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347279/commits/95de5a44b4a6aedc66c57e9c855e49ff71896fb1
X-GitHub-Login: toast003
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ad/adjustor/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ad/adjustor/package.nix b/pkgs/by-name/ad/adjustor/package.nix
index d67cf309f471..c9da540bbab1 100644
--- a/pkgs/by-name/ad/adjustor/package.nix
+++ b/pkgs/by-name/ad/adjustor/package.nix
@@ -5,14 +5,14 @@
 }:
 python3.pkgs.buildPythonApplication rec {
   pname = "adjustor";
-  version = "3.5.2";
+  version = "3.6.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "hhd-dev";
     repo = "adjustor";
     rev = "refs/tags/v${version}";
-    hash = "sha256-9ONWKI68Llh36giIS6nVKNrZYmNAGMfwW2vgPMFuwXM=";
+    hash = "sha256-daHNh/pVi5ru1trveMSqX28C7VSlbKSZMf+x2+ldC2Y=";
   };
 
   propagatedBuildInputs = with python3.pkgs; [
