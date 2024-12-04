From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc/build-helpers/testers: Fix command renamed to script (#352713)
Date: Wed, 04 Dec 2024 22:54:26 +0000
Message-ID: <361898.patch.44ddb2664c27@nixpkgs.nixlore.dev>
In-Reply-To: <361898@nixpkgs.nixlore.dev>
References: <361898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361898/commits/44ddb2664c27f121b9e5a9fd659096792ad5b424
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 67a56f27f2ac90a289ff9182b9ea3d4ea50bd53f)
---
 doc/build-helpers/testers.chapter.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/doc/build-helpers/testers.chapter.md b/doc/build-helpers/testers.chapter.md
index 5c1b704655cf..4ad133d260b6 100644
--- a/doc/build-helpers/testers.chapter.md
+++ b/doc/build-helpers/testers.chapter.md
@@ -364,7 +364,7 @@ including `nativeBuildInputs` to specify dependencies available to the `script`.
 ```nix
 testers.runCommand {
   name = "access-the-internet";
-  command = ''
+  script = ''
     curl -o /dev/null https://example.com
     touch $out
   '';
