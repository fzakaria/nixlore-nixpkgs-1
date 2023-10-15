From: "Vinicius Provenzano" <vinicius@provenzano.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/21] wordninja: init at 2.0.0
Date: Sun, 15 Oct 2023 13:38:39 +0000
Message-ID: <261218.patch.53d86042657b@nixpkgs.nixlore.dev>
In-Reply-To: <261218@nixpkgs.nixlore.dev>
References: <261218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261218/commits/53d86042657b8cd81fe940f9b174ec387f436a70
X-GitHub-Login: nodupe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probabilistically split concatenated words using NLP based on English Wikipedia unigram frequencies.
---
 pkgs/development/python-modules/wordninja/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/wordninja/default.nix b/pkgs/development/python-modules/wordninja/default.nix
index be208584961d..d0594d245b9f 100644
--- a/pkgs/development/python-modules/wordninja/default.nix
+++ b/pkgs/development/python-modules/wordninja/default.nix
@@ -21,6 +21,6 @@ buildPythonPackage rec {
     description = "Probabilistically split concatenated words using NLP based on English Wikipedia uni-gram frequencies";
     homepage = "https://github.com/keredson/wordninja";
     license = licenses.mit;
-    maintainers = with maintainers; [  ];
+    maintainers = with maintainers; [ provenzano ];
   };
 }
