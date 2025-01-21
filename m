From: "Antoine du Hamel" <duhamelantoine1995@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodejs_23: 23.6.0 -> 23.6.1
Date: Tue, 21 Jan 2025 17:15:36 +0000
Message-ID: <375594.patch.92641f18331f@nixpkgs.nixlore.dev>
In-Reply-To: <375594@nixpkgs.nixlore.dev>
References: <375594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375594/commits/92641f18331f4aa5cd583de8ce1ffea87b2fd1c3
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/web/nodejs/v23.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/web/nodejs/v23.nix b/pkgs/development/web/nodejs/v23.nix
index b3312fae6e04..1c0ec4fd25e9 100644
--- a/pkgs/development/web/nodejs/v23.nix
+++ b/pkgs/development/web/nodejs/v23.nix
@@ -14,8 +14,8 @@ let
 in
 buildNodejs {
   inherit enableNpm;
-  version = "23.6.0";
-  sha256 = "d6f3f136dc26d61bd1bafae2a9fc0d5e7f713a6f0067c5e10351bc7ca6574dcd";
+  version = "23.6.1";
+  sha256 = "fefa49dede8733018ada4e30f885808cc4e22167b8ae3233c6d6a23737aff76f";
   patches = [
     ./configure-emulator.patch
     ./configure-armv6-vfpv2.patch
