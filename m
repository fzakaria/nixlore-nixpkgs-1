From: "FUNABARA Masao" <masao@masoo.jp>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ruby_3_2: 3.2.6 -> 3.2.7
Date: Tue, 11 Feb 2025 23:51:32 +0000
Message-ID: <381311.patch.c1fdfb79d72c@nixpkgs.nixlore.dev>
In-Reply-To: <381311@nixpkgs.nixlore.dev>
References: <381311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381311/commits/c1fdfb79d72cd54aabdc2a5688ef310b77fba734
X-GitHub-Login: masoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/ruby/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/ruby/default.nix b/pkgs/development/interpreters/ruby/default.nix
index 78665913fdd7..5d62f268c6aa 100644
--- a/pkgs/development/interpreters/ruby/default.nix
+++ b/pkgs/development/interpreters/ruby/default.nix
@@ -430,8 +430,8 @@ in
   };
 
   ruby_3_2 = generic {
-    version = rubyVersion "3" "2" "6" "";
-    hash = "sha256-2ctl7N8/GGaWOfJji2M3ntb7sX2Trk5ybU6yv2ikg3A=";
+    version = rubyVersion "3" "2" "7" "";
+    hash = "sha256-hIj6Yg/wMzwW1DfyuJC7o7Z/h0X97LFHJWimEUqtl0E=";
     cargoHash = "sha256-CMVx5/+ugDNEuLAvyPN0nGHwQw6RXyfRsMO9I+kyZpk=";
   };
 
