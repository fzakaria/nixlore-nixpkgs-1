From: "chikoyeat" <manavrj.07@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] patch new
Date: Wed, 15 Jan 2025 09:25:30 +0000
Message-ID: <373998.patch.f866f01036e4@nixpkgs.nixlore.dev>
In-Reply-To: <373998@nixpkgs.nixlore.dev>
References: <373998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373998/commits/f866f01036e4f231844f54c11fa09b25aa5e48c2
X-GitHub-Login: qxrein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/extempore/llvm-3.8.0-extempore.patch | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/compilers/extempore/llvm-3.8.0-extempore.patch b/pkgs/development/compilers/extempore/llvm-3.8.0-extempore.patch
index f3540c020f0e..799eb79d66ca 100644
--- a/pkgs/development/compilers/extempore/llvm-3.8.0-extempore.patch
+++ b/pkgs/development/compilers/extempore/llvm-3.8.0-extempore.patch
@@ -1,8 +1,6 @@
 --- lib/AsmParser/LLParser.cpp	2015-12-21 09:07:14.000000000 -0500
 +++ lib/AsmParser/LLParser.cpp	2016-04-11 13:38:21.988165739 -0400
 @@ -1835,8 +1835,14 @@
-     // If the type hasn't been defined yet, create a forward definition and
-     // remember where that forward def'n was seen (in case it never is defined).
      if (!Entry.first) {
 -      Entry.first = StructType::create(Context, Lex.getStrVal());
 -      Entry.second = Lex.getLoc();
