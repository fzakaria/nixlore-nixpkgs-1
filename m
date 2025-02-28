From: "Diogo Correia" <me@diogotc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc: fix grammar in explanation of duneVersion in buildDunePackage
Date: Fri, 28 Feb 2025 18:05:10 +0000
Message-ID: <385856.patch.151350089ae6@nixpkgs.nixlore.dev>
In-Reply-To: <385856@nixpkgs.nixlore.dev>
References: <385856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385856/commits/151350089ae61deae3d79537338215d0dc2e3e87
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/ocaml.section.md | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/doc/languages-frameworks/ocaml.section.md b/doc/languages-frameworks/ocaml.section.md
index acefddc7c2f2..7f2c2a63a00b 100644
--- a/doc/languages-frameworks/ocaml.section.md
+++ b/doc/languages-frameworks/ocaml.section.md
@@ -38,12 +38,12 @@ Here is a simple package example.
 
 - It uses the `fetchFromGitHub` fetcher to get its source.
 
-- It also accept `duneVersion` parameter (valid value are `"1"`, `"2"`, and
-  `"3"`). The recommended practice it to set only if you don't want the default
+- It also accepts a `duneVersion` parameter (valid values are `"1"`, `"2"`, and
+  `"3"`). The recommended practice is to set it only if you don't want the default
   value and/or it depends on something else like package version. You might see
   a not-supported argument `useDune2`. The behavior was `useDune2 = true;` =>
   `duneVersion = "2";` and `useDune2 = false;` => `duneVersion = "1";`. It was
-  used at the time when dune3 didn't existed.
+  used at the time when dune3 didn't exist.
 
 - It sets the optional `doCheck` attribute such that tests will be run with
   `dune runtest -p angstrom` after the build (`dune build -p angstrom`) is
