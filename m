From: "Michael Spradling" <mike@mspradling.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update python312Packages.urwid: 2.6.8 -> 2.6.9
Date: Wed, 13 Mar 2024 15:26:34 +0000
Message-ID: <295628.patch.79c94fa01e3b@nixpkgs.nixlore.dev>
In-Reply-To: <295628@nixpkgs.nixlore.dev>
References: <295628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295628/commits/79c94fa01e3b6d9afc3f9e635c835b1c557ed7ac
X-GitHub-Login: M1Sports20
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/urwid/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/urwid/default.nix b/pkgs/development/python-modules/urwid/default.nix
index e6141601cbdd..cf99c51b983e 100644
--- a/pkgs/development/python-modules/urwid/default.nix
+++ b/pkgs/development/python-modules/urwid/default.nix
@@ -19,7 +19,7 @@
 
 buildPythonPackage rec {
   pname = "urwid";
-  version = "2.6.8";
+  version = "2.6.9";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -28,7 +28,7 @@ buildPythonPackage rec {
     owner = "urwid";
     repo = "urwid";
     rev = "refs/tags/${version}";
-    hash = "sha256-KtIcmAPOcxC9wTq6mKRZWcohH0skYMHlq4mehpn6raY=";
+    hash = "sha256-57dmC0iq7FkCYSXH6I1AgN/HQiuWMAJkUiKMK4yv4Q4=";
   };
 
   postPatch = ''
