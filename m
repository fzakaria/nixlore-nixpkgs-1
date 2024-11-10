From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python312Packages.pyftgl: fix source
Date: Sun, 10 Nov 2024 11:41:49 +0000
Message-ID: <354973.patch.beceecb51336@nixpkgs.nixlore.dev>
In-Reply-To: <354973@nixpkgs.nixlore.dev>
References: <354973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354973/commits/beceecb51336d5a52e71a744f9d5f24b63c8f3b8
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyftgl/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pyftgl/default.nix b/pkgs/development/python-modules/pyftgl/default.nix
index 0bd0cf6a88db..76d0bc6804e5 100644
--- a/pkgs/development/python-modules/pyftgl/default.nix
+++ b/pkgs/development/python-modules/pyftgl/default.nix
@@ -23,9 +23,9 @@ buildPythonPackage rec {
 
   src = fetchFromGitHub {
     owner = "umlaeute";
-    repo = "${pname}-${version}";
-    rev = version;
-    sha256 = "12zcjv4cwwjihiaf74kslrdmmk4bs47h7006gyqfwdfchfjdgg4r";
+    repo = "pyftgl";
+    rev = "refs/tags/${version}";
+    sha256 = "sha256-mbzXpIPMNe6wfwaAAw/Ri8xaW6Z6kuNUhFFyzsiW7Is=";
   };
 
   postPatch =
