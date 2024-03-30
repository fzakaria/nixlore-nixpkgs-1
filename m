From: "naturecodevoid" <44983869+naturecodevoid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Alphabetize arguments
Date: Sat, 30 Mar 2024 05:15:07 +0000
Message-ID: <300169.patch.3bb637318bb7@nixpkgs.nixlore.dev>
In-Reply-To: <300169@nixpkgs.nixlore.dev>
References: <300169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300169/commits/3bb637318bb75f0f5f65a87c3335dff3e1356b4b
X-GitHub-Login: amsam0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/kivy/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/kivy/default.nix b/pkgs/development/python-modules/kivy/default.nix
index 1dcfdb6c2563..ce8503f19273 100644
--- a/pkgs/development/python-modules/kivy/default.nix
+++ b/pkgs/development/python-modules/kivy/default.nix
@@ -6,7 +6,7 @@
 , Accelerate, ApplicationServices, AVFoundation, libcxx
 , withGstreamer ? true
 , gst_all_1
-, pillow, requests, pygments, packaging
+, packaging, pillow, pygments, requests
 }:
 
 buildPythonPackage rec {
