From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] twinkle: unstable-2023-03-25 -> unstable-2024-20-11
Date: Wed, 11 Dec 2024 01:57:54 +0000
Message-ID: <364092.patch.b33f750edba5@nixpkgs.nixlore.dev>
In-Reply-To: <364092@nixpkgs.nixlore.dev>
References: <364092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364092/commits/b33f750edba5d2970e1d9fa3a33da579e2e150b4
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/twinkle/default.nix       | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/twinkle/default.nix b/pkgs/applications/networking/instant-messengers/twinkle/default.nix
index d86fad39c334..3a2c62e277ab 100644
--- a/pkgs/applications/networking/instant-messengers/twinkle/default.nix
+++ b/pkgs/applications/networking/instant-messengers/twinkle/default.nix
@@ -22,13 +22,13 @@
 
 mkDerivation rec {
   pname = "twinkle";
-  version = "unstable-2023-03-25";
+  version = "unstable-2024-20-11";
 
   src = fetchFromGitHub {
     owner = "LubosD";
     repo = "twinkle";
-    rev = "355813d5640ad58c84dc063826069384470ce310";
-    hash = "sha256-u+RewFwW17Oz2+lJLlmwebaGn4ebTBquox9Av7Jh1as=";
+    rev = "e067dcba28f4e2acd7f71b875fc4168e9706aaaa";
+    hash = "sha256-3YtZwP/ugWOSfUa4uaEAEEsk9i5j93eLt5lHgAu5qqI=";
   };
 
   buildInputs = [
