From: "Arthur Gautier" <arthur.gautier@arista.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgsLLVM.gettext: fixup clang compilation
Date: Sat, 09 Nov 2024 04:57:23 +0000
Message-ID: <354682.patch.75584cdd1406@nixpkgs.nixlore.dev>
In-Reply-To: <354682@nixpkgs.nixlore.dev>
References: <354682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354682/commits/75584cdd1406f1625faff4cd60ebaa9a83f2bec6
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gettext/fix-getcwd-clang.patch | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/gettext/fix-getcwd-clang.patch b/pkgs/development/libraries/gettext/fix-getcwd-clang.patch
index fb040b652681..ae253b3cd0ec 100644
--- a/pkgs/development/libraries/gettext/fix-getcwd-clang.patch
+++ b/pkgs/development/libraries/gettext/fix-getcwd-clang.patch
@@ -17,7 +17,7 @@ index e7cb9b962..666a624b0 100644
 +++ b/gettext-runtime/intl/dcigettext.c
 @@ -1,5 +1,5 @@
  /* Implementation of the internal dcigettext function.
--   Copyright (C) 1995-2021 Free Software Foundation, Inc.
+-   Copyright (C) 1995-2020 Free Software Foundation, Inc.
 +   Copyright (C) 1995-2023 Free Software Foundation, Inc.
  
     This program is free software: you can redistribute it and/or modify
@@ -42,7 +42,7 @@ index bb00555ee..536e8bd43 100644
 +++ b/gettext-runtime/intl/gettextP.h
 @@ -1,5 +1,5 @@
  /* Header describing internals of libintl library.
--   Copyright (C) 1995-2021 Free Software Foundation, Inc.
+-   Copyright (C) 1995-2020 Free Software Foundation, Inc.
 +   Copyright (C) 1995-2023 Free Software Foundation, Inc.
     Written by Ulrich Drepper <drepper@cygnus.com>, 1995.
  
