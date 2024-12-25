From: "FUNABARA Masao" <masao@masoo.jp>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ruby_3_4: 3.4.0 > 3.4.1
Date: Wed, 25 Dec 2024 07:38:31 +0000
Message-ID: <368077.patch.040442cf6e5d@nixpkgs.nixlore.dev>
In-Reply-To: <368077@nixpkgs.nixlore.dev>
References: <368077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368077/commits/040442cf6e5d195e3f7a1ecc4062e8b3fd3c5411
X-GitHub-Login: masoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/ruby/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/ruby/default.nix b/pkgs/development/interpreters/ruby/default.nix
index 963f5a7339f1..b4f97800205f 100644
--- a/pkgs/development/interpreters/ruby/default.nix
+++ b/pkgs/development/interpreters/ruby/default.nix
@@ -441,8 +441,8 @@ in
   };
 
   ruby_3_4 = generic {
-    version = rubyVersion "3" "4" "0" "";
-    hash = "sha256-BoyFI0QhdL00AOeG9KaVI1LIKxufYhD9F/tIIwhtM3k=";
+    version = rubyVersion "3" "4" "1" "";
+    hash = "sha256-PTheXSLTaLBkyBehPtjjzD9xp3BdftG654ATwzqnyH8=";
     cargoHash = "sha256-kdfNY8wVmSRR+cwEDYge/HDPRvdTNKLk/BhgqQeelOg=";
   };
 }
