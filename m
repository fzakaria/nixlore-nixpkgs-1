From: "FUNABARA Masao" <masao@masoo.jp>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ruby_3_4: 3.4.0.preview2 -> 3.4.0
Date: Wed, 25 Dec 2024 07:38:30 +0000
Message-ID: <368077.patch.b21d691b741f@nixpkgs.nixlore.dev>
In-Reply-To: <368077@nixpkgs.nixlore.dev>
References: <368077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368077/commits/b21d691b741f75317a6b52ee254d23c51ba096fa
X-GitHub-Login: masoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/ruby/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/ruby/default.nix b/pkgs/development/interpreters/ruby/default.nix
index 359c71402e70..963f5a7339f1 100644
--- a/pkgs/development/interpreters/ruby/default.nix
+++ b/pkgs/development/interpreters/ruby/default.nix
@@ -441,8 +441,8 @@ in
   };
 
   ruby_3_4 = generic {
-    version = rubyVersion "3" "4" "0" "preview2";
-    hash = "sha256-RDzX7FSt5HhryXTOn11J8XKmD47chLWXt/4r0qlLg3E=";
+    version = rubyVersion "3" "4" "0" "";
+    hash = "sha256-BoyFI0QhdL00AOeG9KaVI1LIKxufYhD9F/tIIwhtM3k=";
     cargoHash = "sha256-kdfNY8wVmSRR+cwEDYge/HDPRvdTNKLk/BhgqQeelOg=";
   };
 }
