From: "MyGitHubBlueberry" <MyGitHubBlueberry@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] pywal16: init at 3.5.5 updated maintainer name in default.nix with lowercase
Date: Sat, 18 May 2024 14:49:25 +0000
Message-ID: <312684.patch.6f718b9259da@nixpkgs.nixlore.dev>
In-Reply-To: <312684@nixpkgs.nixlore.dev>
References: <312684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312684/commits/6f718b9259da55d9fb4af5a1ae3c602bd6f9ce25
X-GitHub-Login: MyGitHubBlueberry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pywal16/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pywal16/default.nix b/pkgs/development/python-modules/pywal16/default.nix
index fe06be1f584d..a0b5945f13df 100644
--- a/pkgs/development/python-modules/pywal16/default.nix
+++ b/pkgs/development/python-modules/pywal16/default.nix
@@ -51,6 +51,6 @@ buildPythonPackage rec {
       homepage = "https://github.com/eylles/pywal16";
       changelog = "https://github.com/eylles/pywal16/blob/${version}/CHANGELOG.md";
       license = lib.licenses.mit;
-      maintainers = with lib.maintainers; [ MyGitHubBlueberry ]; /* i am affraid of maintaining this; I would love to change it "Fresheyeball", but idk if i am allowed to */
+      maintainers = with lib.maintainers; [ mygithubblueberry ]; /* i am affraid of maintaining this; I would love to change it "Fresheyeball", but idk if i am allowed to */
   };
 }
