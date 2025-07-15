From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.frida-python: 16.7.11 -> 17.2.11
Date: Tue, 15 Jul 2025 12:57:04 +0000
Message-ID: <425408.c3073496957@nixpkgs.nixlore.dev>
In-Reply-To: <425408@nixpkgs.nixlore.dev>
References: <425408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425408#issuecomment-3073496957
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 425408`
Commit: `45d9c57e0c1ecb3b724d333bf47eeea75eb891b6`

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- diffoscope
- diffoscope.dist
- diffoscope.man

  :white_check_mark: 19 packages built:

- androguard (python313Packages.androguard)
- androguard.dist (python313Packages.androguard.dist)
- apkleaks
- apkleaks.dist
- fdroidserver
- fdroidserver.dist
- frida-tools
- frida-tools.dist
- jadx
- jnitrace
- jnitrace.dist
- python312Packages.androguard
- python312Packages.androguard.dist
- python312Packages.frida-python
- python312Packages.frida-python.dist
- python313Packages.frida-python
- python313Packages.frida-python.dist
- quark-engine
- quark-engine.dist

---
### `aarch64-linux`

  :x: 11 packages failed to build:

- androguard (python313Packages.androguard)
- androguard.dist (python313Packages.androguard.dist)
- apkleaks
- apkleaks.dist
- fdroidserver
- fdroidserver.dist
- jadx
- python312Packages.androguard
- python312Packages.androguard.dist
- quark-engine
- quark-engine.dist

  :white_check_mark: 8 packages built:

- frida-tools
- frida-tools.dist
- jnitrace
- jnitrace.dist
- python312Packages.frida-python
- python312Packages.frida-python.dist
- python313Packages.frida-python
- python313Packages.frida-python.dist

---

Error logs: `aarch64-linux`

androguard
<pre>tests/test_analysis.py::AnalysisTest::testXrefs PASSED                   [  9%]
tests/test_annotations.py::AnnotationTest::testAnnotation PASSED         [ 10%]
tests/test_apk.py::APKTest::testAPK PASSED                               [ 10%]
tests/test_apk.py::APKTest::testAPKActivitiesAreString PASSED            [ 11%]
tests/test_apk.py::APKTest::testAPKCert PASSED                           [ 12%]
tests/test_apk.py::APKTest::testAPKCertFingerprint PASSED                [ 13%]
tests/test_apk.py::APKTest::testAPKIntentFilters PASSED                  [ 13%]
tests/test_apk.py::APKTest::testAPKManifest PASSED                       [ 14%]
tests/test_apk.py::APKTest::testAPKPermissions PASSED                    [ 15%]
tests/test_apk.py::APKTest::testAPKWrapper PASSED                        [ 16%]
tests/test_apk.py::APKTest::testAPKWrapperRaw PASSED                     [ 17%]
tests/test_apk.py::APKTest::testAPKWrapperUnsigned PASSED                [ 17%]
tests/test_apk.py::APKTest::testAPKv2Signature PASSED                    [ 18%]
tests/test_apk.py::APKTest::testAdaptiveIcon PASSED                      [ 19%]
tests/test_apk.py::APKTest::testApksignAPKs PASSED                       [ 20%]
tests/test_apk.py::APKTest::testCustomPermissionProtectionLevel PASSED   [ 20%]
tests/test_apk.py::APKTest::testEffectiveTargetSdkVersion PASSED         [ 21%]
tests/test_apk.py::APKTest::testFeatures PASSED                          [ 22%]
tests/test_apk.py::APKTest::testFrameworkResAPK PASSED                   [ 23%]
tests/test_apk.py::APKTest::testMultiDexAPK </pre>
