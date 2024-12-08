From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] todesk: fix fhsenv version
Date: Sun, 08 Dec 2024 11:19:41 +0000
Message-ID: <363177.patch.4d25e6ad76e4@nixpkgs.nixlore.dev>
In-Reply-To: <363177@nixpkgs.nixlore.dev>
References: <363177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363177/commits/4d25e6ad76e47ec045797d6504e280133994908b
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/todesk/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/to/todesk/package.nix b/pkgs/by-name/to/todesk/package.nix
index 24f9ec992a41..7891ca6e656e 100644
--- a/pkgs/by-name/to/todesk/package.nix
+++ b/pkgs/by-name/to/todesk/package.nix
@@ -76,7 +76,7 @@ let
 in
 buildFHSEnv {
   inherit version;
-  name = "todesk";
+  pname = "todesk";
   targetPkgs = pkgs: [
     todesk-unwrapped
     pulseaudio
