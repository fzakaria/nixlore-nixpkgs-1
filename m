From: "hacker1024" <hacker1024@users.sourceforge.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] docs/dart: Fix example autoPubspecLock syntax
Date: Wed, 10 Jan 2024 09:41:30 +0000
Message-ID: <280003.patch.a2cbeb19b4bb@nixpkgs.nixlore.dev>
In-Reply-To: <280003@nixpkgs.nixlore.dev>
References: <280003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280003/commits/a2cbeb19b4bb7be059c0d1cb306b93ffa364b4d7
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/dart.section.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/doc/languages-frameworks/dart.section.md b/doc/languages-frameworks/dart.section.md
index 97817c5dcccc..fca87fa70e4e 100644
--- a/doc/languages-frameworks/dart.section.md
+++ b/doc/languages-frameworks/dart.section.md
@@ -15,7 +15,7 @@ Alternatively, `autoPubspecLock` can be used instead, and set to a path to a reg
 
 ::: {.warning}
 When using `autoPubspecLock` with a local source directory, make sure to use a
-concatenation operator (e.g. `autoPubspecLock = ${src} + "/pubspec.lock";`), and
+concatenation operator (e.g. `autoPubspecLock = src + "/pubspec.lock";`), and
 not string interpolation.
 
 String interpolation will copy your entire source directory to the Nix store and
