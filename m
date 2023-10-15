From: "Vinicius Provenzano" <vinicius@provenzano.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/21] text2digits: init at 0.10.0
Date: Sun, 15 Oct 2023 13:38:37 +0000
Message-ID: <261218.patch.5adf7e2c7cb7@nixpkgs.nixlore.dev>
In-Reply-To: <261218@nixpkgs.nixlore.dev>
References: <261218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261218/commits/5adf7e2c7cb786ec17af61ef0f463788f3a7021e
X-GitHub-Login: nodupe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Converts text such as "twenty three" to number/digit "23" in any sentence
---
 pkgs/development/python-modules/text2digits/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/text2digits/default.nix b/pkgs/development/python-modules/text2digits/default.nix
index 59922e996106..985be3f099b6 100644
--- a/pkgs/development/python-modules/text2digits/default.nix
+++ b/pkgs/development/python-modules/text2digits/default.nix
@@ -21,6 +21,6 @@ buildPythonPackage rec {
     description = "A small library to convert text numbers to digits in a string";
     homepage = "https://github.com/careless25/text2digits";
     license = licenses.mit;
-    maintainers = with maintainers; [  ];
+    maintainers = with maintainers; [ provenzano ];
   };
 }
