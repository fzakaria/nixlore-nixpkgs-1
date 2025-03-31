From: "nikstur" <nikstur@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] botan3: 3.6.1 -> 3.7.1
Date: Mon, 31 Mar 2025 08:48:01 +0000
Message-ID: <394846.patch.d20aa4b74350@nixpkgs.nixlore.dev>
In-Reply-To: <394846@nixpkgs.nixlore.dev>
References: <394846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394846/commits/d20aa4b743508e4f82d94d29c7b025be872e335e
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/botan/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/botan/default.nix b/pkgs/development/libraries/botan/default.nix
index 0e482049b11a..f6c1e6a414bf 100644
--- a/pkgs/development/libraries/botan/default.nix
+++ b/pkgs/development/libraries/botan/default.nix
@@ -122,8 +122,8 @@ let
 in
 {
   botan3 = common {
-    version = "3.6.1";
-    hash = "sha256-fLhXXYjSMsdxdHadf54ku0REQWBYWYbuvWbnScuakIk=";
+    version = "3.7.1";
+    hash = "sha256-/AYgRjRhyq6o5g8GcR1+Q3o60e69beSsKcFLvZAczRs=";
   };
 
   botan2 = common {
