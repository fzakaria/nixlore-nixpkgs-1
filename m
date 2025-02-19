From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 42/50] webdav: unpin go
Date: Wed, 19 Feb 2025 09:48:43 +0000
Message-ID: <383299.patch.5216f13e3915@nixpkgs.nixlore.dev>
In-Reply-To: <383299@nixpkgs.nixlore.dev>
References: <383299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383299/commits/5216f13e39156812337e1b5d85798fbb0e6d09f8
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/webdav/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/we/webdav/package.nix b/pkgs/by-name/we/webdav/package.nix
index 1e30d40a9776..de63bb6fe309 100644
--- a/pkgs/by-name/we/webdav/package.nix
+++ b/pkgs/by-name/we/webdav/package.nix
@@ -1,6 +1,6 @@
-{ lib, fetchFromGitHub, buildGo123Module }:
+{ lib, fetchFromGitHub, buildGoModule }:
 
-buildGo123Module rec {
+buildGoModule rec {
   pname = "webdav";
   version = "5.7.3";
 
