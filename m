From: "Robbe Van Petegem" <git@robbevp.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/48] ruby_3_3: 3.3.6 -> 3.3.7
Date: Sun, 13 Apr 2025 18:27:52 +0000
Message-ID: <398415.patch.4c1e13d740f6@nixpkgs.nixlore.dev>
In-Reply-To: <398415@nixpkgs.nixlore.dev>
References: <398415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398415/commits/4c1e13d740f6c69688579928da33b4413d8d979d
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ff3c87a179ba85a63971bb5d6a8231b3723e5e61)
---
 pkgs/development/interpreters/ruby/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/ruby/default.nix b/pkgs/development/interpreters/ruby/default.nix
index b4f97800205f..37dc680d8b5b 100644
--- a/pkgs/development/interpreters/ruby/default.nix
+++ b/pkgs/development/interpreters/ruby/default.nix
@@ -435,8 +435,8 @@ in
   };
 
   ruby_3_3 = generic {
-    version = rubyVersion "3" "3" "6" "";
-    hash = "sha256-jcSP/68nD4bxAZBT8o5R5NpMzjKjZ2CgYDqa7mfX/Y0=";
+    version = rubyVersion "3" "3" "7" "";
+    hash = "sha256-nDfDsSKIx67CDKEhznaEW+W7XXdmKiSRllGq8dEshig=";
     cargoHash = "sha256-GeelTMRFIyvz1QS2L+Q3KAnyQy7jc0ejhx3TdEFVEbk=";
   };
 
