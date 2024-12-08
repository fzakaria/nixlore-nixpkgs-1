From: "Nadir Ishiguro" <23151917+nadir-ishiguro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] yadm: 3.2.2 -> 3.3.0
Date: Sun, 08 Dec 2024 10:02:56 +0000
Message-ID: <363139.patch.b5991f08903a@nixpkgs.nixlore.dev>
In-Reply-To: <363139@nixpkgs.nixlore.dev>
References: <363139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363139/commits/b5991f08903a48374aaa0525ef20471e09d43ddc
X-GitHub-Login: nadir-ishiguro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yadm/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ya/yadm/package.nix b/pkgs/by-name/ya/yadm/package.nix
index d9cb99fce0a1..b7bd0d18da74 100644
--- a/pkgs/by-name/ya/yadm/package.nix
+++ b/pkgs/by-name/ya/yadm/package.nix
@@ -30,7 +30,7 @@
 
 resholve.mkDerivation rec {
   pname = "yadm";
-  version = "3.2.2";
+  version = "3.3.0";
 
   nativeBuildInputs = [ installShellFiles ];
 
@@ -38,7 +38,7 @@ resholve.mkDerivation rec {
     owner = "TheLocehiliosan";
     repo = "yadm";
     rev = version;
-    hash = "sha256-GcuqMlE8oef9+LIqKoCotktU7GcgPBE9CTVrZ8bKhv4=";
+    hash = "sha256-VQhfRtg9wtquJGjhB8fFQqHIJ5GViMfNQQep13ZH5SE=";
   };
 
   dontConfigure = true;
