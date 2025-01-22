From: "Antoine du Hamel" <duhamelantoine1995@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodejs_23: 23.6.0 -> 23.6.1
Date: Wed, 22 Jan 2025 10:44:22 +0000
Message-ID: <375785.patch.4abaee5dc038@nixpkgs.nixlore.dev>
In-Reply-To: <375785@nixpkgs.nixlore.dev>
References: <375785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375785/commits/4abaee5dc0384dd5b8bca6080aa7caba06efb6a6
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 92641f18331f4aa5cd583de8ce1ffea87b2fd1c3)
---
 pkgs/development/web/nodejs/v23.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/web/nodejs/v23.nix b/pkgs/development/web/nodejs/v23.nix
index fbf703521091..f27a42cc548b 100644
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
