From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] python311Packages.tailscale: 0.3.0 -> 0.6.0 (#265627)
Date: Fri, 10 Nov 2023 16:58:36 +0000
Message-ID: <266703.patch.d247c57a7488@nixpkgs.nixlore.dev>
In-Reply-To: <266703@nixpkgs.nixlore.dev>
References: <266703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266703/commits/d247c57a748824e2691f003b3e295bc906a97645
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: frenck/python-tailscale@refs/tags/v0.3.0...v0.6.0

Changelog:
- https://github.com/frenck/python-tailscale/releases/tag/v0.4.0
- https://github.com/frenck/python-tailscale/releases/tag/v0.5.0
- https://github.com/frenck/python-tailscale/releases/tag/v0.6.0
---
 pkgs/development/python-modules/tailscale/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/tailscale/default.nix b/pkgs/development/python-modules/tailscale/default.nix
index d40e9adafbc5..c146c7fd9bd8 100644
--- a/pkgs/development/python-modules/tailscale/default.nix
+++ b/pkgs/development/python-modules/tailscale/default.nix
@@ -17,7 +17,7 @@ buildPythonPackage rec {
   version = "0.6.0";
   format = "pyproject";
 
-  disabled = pythonOlder "3.8";
+  disabled = pythonOlder "3.11";
 
   src = fetchFromGitHub {
     owner = "frenck";
