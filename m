From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] pretix: relax kombu
Date: Tue, 06 Aug 2024 18:37:24 +0000
Message-ID: <332791.patch.408a3366672f@nixpkgs.nixlore.dev>
In-Reply-To: <332791@nixpkgs.nixlore.dev>
References: <332791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332791/commits/408a3366672f32aecfcb2629d09eeb316b6e1119
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/pretix/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/pr/pretix/package.nix b/pkgs/by-name/pr/pretix/package.nix
index 53955e458589..4ce7fb727422 100644
--- a/pkgs/by-name/pr/pretix/package.nix
+++ b/pkgs/by-name/pr/pretix/package.nix
@@ -95,6 +95,7 @@ python.pkgs.buildPythonApplication rec {
 
   pythonRelaxDeps = [
     "importlib-metadata"
+    "kombu"
     "pillow"
     "protobuf"
     "python-bidi"
