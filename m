From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Colcon
Date: Sun, 06 Apr 2025 09:48:38 +0000
Message-ID: <396406.r2745092891@nixpkgs.nixlore.dev>
In-Reply-To: <396406@nixpkgs.nixlore.dev>
References: <396406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396406#pullrequestreview-2745092891
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

```diff
@@ -2,16 +2,12 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  pytest,
-  pytest-cov,
-  pytest-repeat,
   pytestCheckHook,
   setuptools,
   python-dateutil,
   pyyaml,
   empy,
   distlib,
-  flake8,
   packaging,
 }:
 buildPythonPackage rec {
@@ -37,9 +33,7 @@ buildPythonPackage rec {
   ];
 
   nativeCheckInputs = [
-    pytest-cov
     pytestCheckHook
-    flake8
   ];
 
   # Skip the linter and spell check tests that require additional dependencies
```

Please combine all commits into one commit, and use the commit message:
`python3Packages.colcon: init at 0.19.0`
