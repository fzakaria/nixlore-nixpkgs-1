From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treewide: Remove python 3.5 checks
Date: Sat, 18 May 2024 00:24:17 +0000
Message-ID: <312552.patch.1c430ea915e7@nixpkgs.nixlore.dev>
In-Reply-To: <312552@nixpkgs.nixlore.dev>
References: <312552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312552/commits/1c430ea915e7187d69f0f787eb74c6273dde0754
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/pulseaudio-dlna/zeroconf.nix     | 5 +----
 pkgs/applications/networking/protonvpn-cli/2.nix         | 3 ---
 pkgs/applications/networking/protonvpn-cli/default.nix   | 3 ---
 pkgs/applications/version-management/peru/default.nix    | 2 --
 pkgs/development/python-modules/aiohttp-cors/default.nix | 9 ++-------
 pkgs/development/python-modules/aioimaplib/default.nix   | 3 ---
 pkgs/development/python-modules/aiolip/default.nix       | 2 --
 .../development/python-modules/aioprocessing/default.nix | 3 ---
 pkgs/development/python-modules/aioresponses/default.nix | 3 ---
 .../python-modules/async-generator/default.nix           | 3 ---
 pkgs/development/python-modules/base58/default.nix       | 2 --
 pkgs/development/python-modules/bech32/default.nix       | 4 ----
 pkgs/development/python-modules/boltztrap2/default.nix   | 4 ----
 pkgs/development/python-modules/bugsnag/default.nix      | 3 ---
 pkgs/development/python-modules/calver/default.nix       | 2 +-
 pkgs/development/python-modules/cement/default.nix       | 2 +-
 .../python-modules/charset-normalizer/default.nix        | 2 +-
 pkgs/development/python-modules/clifford/default.nix     | 3 ---
 pkgs/development/python-modules/coverage/default.nix     | 4 ----
 pkgs/development/python-modules/crc32c/default.nix       | 4 +---
 pkgs/development/python-modules/cssselect2/default.nix   | 2 --
 pkgs/development/python-modules/debian/default.nix       | 3 ---
 pkgs/development/python-modules/distorm3/default.nix     | 3 ---
 .../python-modules/django-haystack/default.nix           | 3 ---
 .../python-modules/django-modelcluster/default.nix       | 3 ---
 .../python-modules/django-timezone-field/default.nix     | 3 ++-
 pkgs/development/python-modules/dllogger/default.nix     | 3 ---
 pkgs/development/python-modules/dpcontracts/default.nix  | 2 --
 pkgs/development/python-modules/eth-hash/default.nix     | 2 +-
 pkgs/development/python-modules/ezdxf/default.nix        | 3 ---
 pkgs/development/python-modules/falcon/default.nix       | 1 -
 pkgs/development/python-modules/fastimport/default.nix   | 3 ---
 .../development/python-modules/finvizfinance/default.nix | 3 ---
 pkgs/development/python-modules/foobot-async/default.nix | 3 ---
 .../python-modules/git-filter-repo/default.nix           | 3 ---
 pkgs/development/python-modules/googlemaps/default.nix   | 3 ---
 pkgs/development/python-modules/gunicorn/default.nix     | 3 ---
 pkgs/development/python-modules/hickle/default.nix       | 3 ---
 pkgs/development/python-modules/hjson/default.nix        | 3 ---
 pkgs/development/python-modules/imap-tools/default.nix   | 3 ---
 pkgs/development/python-modules/ipympl/default.nix       | 3 ---
 .../python-modules/jupyter-telemetry/default.nix         | 2 --
 .../python-modules/keyrings-cryptfile/default.nix        | 3 ---
 pkgs/development/python-modules/lime/default.nix         | 3 ---
 pkgs/development/python-modules/logfury/default.nix      | 3 ---
 pkgs/development/python-modules/lz4/default.nix          | 3 ---
 pkgs/development/python-modules/markdown2/default.nix    | 3 ---
 pkgs/development/python-modules/mat2/default.nix         | 3 ---
 .../python-modules/mattermostdriver/default.nix          | 3 ---
 pkgs/development/python-modules/meeko/default.nix        | 3 ---
 pkgs/development/python-modules/mmcif-pdbx/default.nix   | 3 ---
 pkgs/development/python-modules/mortgage/default.nix     | 3 ---
 pkgs/development/python-modules/moviepy/default.nix      | 3 ---
 pkgs/development/python-modules/msgraph-core/default.nix | 4 ----
 pkgs/development/python-modules/mypy/extensions.nix      | 4 ----
 pkgs/development/python-modules/od/default.nix           | 3 ---
 .../python-modules/openhomedevice/default.nix            | 3 ---
 pkgs/development/python-modules/pathlib2/default.nix     | 6 +-----
 pkgs/development/python-modules/periodiq/default.nix     | 3 ---
 .../python-modules/phx-class-registry/default.nix        | 2 --
 pkgs/development/python-modules/pvextractor/default.nix  | 3 ---
 pkgs/development/python-modules/py-cid/default.nix       | 2 --
 pkgs/development/python-modules/py-multiaddr/default.nix | 2 --
 pkgs/development/python-modules/pycarwings2/default.nix  | 3 ---
 pkgs/development/python-modules/pycm/default.nix         | 3 ---
 pkgs/development/python-modules/pycurl/default.nix       | 3 +--
 pkgs/development/python-modules/pydot/default.nix        | 4 ----
 pkgs/development/python-modules/pyfakefs/default.nix     | 3 ---
 pkgs/development/python-modules/pygatt/default.nix       | 3 ---
 pkgs/development/python-modules/pymediaroom/default.nix  | 2 --
 pkgs/development/python-modules/pymitv/default.nix       | 2 --
 pkgs/development/python-modules/pypca/default.nix        | 2 --
 pkgs/development/python-modules/pyrender/default.nix     | 3 ---
 pkgs/development/python-modules/pysbd/default.nix        | 2 --
 .../python-modules/pyserial-asyncio/default.nix          | 3 ---
 pkgs/development/python-modules/pytest-cid/default.nix   | 2 --
 pkgs/development/python-modules/pytest-click/default.nix | 2 --
 .../development/python-modules/pytest-flakes/default.nix | 3 +--
 .../python-modules/pytest-random-order/default.nix       | 3 ---
 .../python-modules/pytest-resource-path/default.nix      | 2 --
 .../python-modules/pytest-snapshot/default.nix           | 3 ---
 pkgs/development/python-modules/python-gammu/default.nix | 3 ---
 pkgs/development/python-modules/python-tado/default.nix  | 3 ---
 .../python-modules/pytikz-allefeld/default.nix           | 3 ---
 pkgs/development/python-modules/pywebview/default.nix    | 2 --
 pkgs/development/python-modules/qudida/default.nix       | 3 ---
 pkgs/development/python-modules/relatorio/default.nix    | 3 ---
 .../development/python-modules/repeated-test/default.nix | 3 ---
 pkgs/development/python-modules/rzpipe/default.nix       | 3 ---
 pkgs/development/python-modules/sdkmanager/default.nix   | 3 ---
 pkgs/development/python-modules/seekpath/default.nix     | 3 +--
 .../python-modules/sentence-splitter/default.nix         | 3 ---
 pkgs/development/python-modules/sentinels/default.nix    | 3 ---
 .../python-modules/somfy-mylink-synergy/default.nix      | 3 ---
 pkgs/development/python-modules/starline/default.nix     | 3 ---
 pkgs/development/python-modules/synergy/default.nix      | 2 --
 pkgs/development/python-modules/telethon/default.nix     | 2 --
 pkgs/development/python-modules/tinydb/default.nix       | 2 --
 .../development/python-modules/ufonormalizer/default.nix | 4 +---
 pkgs/development/python-modules/uharfbuzz/default.nix    | 3 ---
 pkgs/development/python-modules/unidecode/default.nix    | 3 ---
 pkgs/development/python-modules/wrapio/default.nix       | 3 ---
 .../python-modules/xpath-expressions/default.nix         | 2 --
 pkgs/development/python-modules/yanc/default.nix         | 4 ++--
 pkgs/development/tools/bashate/default.nix               | 2 --
 105 files changed, 17 insertions(+), 290 deletions(-)

diff --git a/pkgs/applications/audio/pulseaudio-dlna/zeroconf.nix b/pkgs/applications/audio/pulseaudio-dlna/zeroconf.nix
index d4f3306697d7..aad3d335abc3 100644
--- a/pkgs/applications/audio/pulseaudio-dlna/zeroconf.nix
+++ b/pkgs/applications/audio/pulseaudio-dlna/zeroconf.nix
@@ -2,8 +2,6 @@
 , buildPythonPackage
 , fetchPypi
 , ifaddr
-, typing
-, pythonOlder
 , netifaces
 , six
 , enum-compat
@@ -18,8 +16,7 @@ buildPythonPackage rec {
     sha256 = "0ykzg730n915qbrq9bn5pn06bv6rb5zawal4sqjyfnjjm66snkj3";
   };
 
-  propagatedBuildInputs = [ netifaces six enum-compat ifaddr ]
-    ++ lib.optionals (pythonOlder "3.5") [ typing ];
+  propagatedBuildInputs = [ netifaces six enum-compat ifaddr ];
 
   meta = with lib; {
     description = "A pure python implementation of multicast DNS service discovery";
diff --git a/pkgs/applications/networking/protonvpn-cli/2.nix b/pkgs/applications/networking/protonvpn-cli/2.nix
index c8f21cfc0df9..a25609b932e9 100644
--- a/pkgs/applications/networking/protonvpn-cli/2.nix
+++ b/pkgs/applications/networking/protonvpn-cli/2.nix
@@ -1,7 +1,6 @@
 { lib
 , buildPythonApplication
 , fetchFromGitHub
-, pythonOlder
 , requests
 , docopt
 , pythondialog
@@ -16,8 +15,6 @@ buildPythonApplication rec {
   version = "2.2.12";
   format = "setuptools";
 
-  disabled = pythonOlder "3.5";
-
   src = fetchFromGitHub {
     owner = "Rafficer";
     repo = "linux-cli-community";
diff --git a/pkgs/applications/networking/protonvpn-cli/default.nix b/pkgs/applications/networking/protonvpn-cli/default.nix
index e480ab5f67b1..2f40b024071f 100644
--- a/pkgs/applications/networking/protonvpn-cli/default.nix
+++ b/pkgs/applications/networking/protonvpn-cli/default.nix
@@ -1,6 +1,5 @@
 { lib
 , buildPythonApplication
-, pythonOlder
 , fetchFromGitHub
 , protonvpn-nm-lib
 , pythondialog
@@ -12,8 +11,6 @@ buildPythonApplication rec {
   version = "3.13.0";
   format = "setuptools";
 
-  disabled = pythonOlder "3.5";
-
   src = fetchFromGitHub {
     owner = "protonvpn";
     repo = "linux-cli";
diff --git a/pkgs/applications/version-management/peru/default.nix b/pkgs/applications/version-management/peru/default.nix
index 5637471711b1..1c69db357829 100644
--- a/pkgs/applications/version-management/peru/default.nix
+++ b/pkgs/applications/version-management/peru/default.nix
@@ -4,8 +4,6 @@ python3Packages.buildPythonApplication rec {
   pname = "peru";
   version = "1.2.0";
 
-  disabled = python3Packages.pythonOlder "3.5";
-
   src = fetchFromGitHub {
     owner = "buildinspace";
     repo = "peru";
diff --git a/pkgs/development/python-modules/aiohttp-cors/default.nix b/pkgs/development/python-modules/aiohttp-cors/default.nix
index ad6033ca4f27..83b490ead2a2 100644
--- a/pkgs/development/python-modules/aiohttp-cors/default.nix
+++ b/pkgs/development/python-modules/aiohttp-cors/default.nix
@@ -1,6 +1,4 @@
-{ lib, buildPythonPackage, fetchPypi, pythonOlder
-, typing ? null, aiohttp
-}:
+{ lib, buildPythonPackage, fetchPypi, aiohttp }:
 
 buildPythonPackage rec {
   pname = "aiohttp-cors";
@@ -12,10 +10,7 @@ buildPythonPackage rec {
     sha256 = "0pczn54bqd32v8zhfbjfybiza6xh1szwxy6as577dn8g23bwcfad";
   };
 
-  disabled = pythonOlder "3.5";
-
-  propagatedBuildInputs = [ aiohttp ]
-  ++ lib.optional (pythonOlder "3.5") typing;
+  propagatedBuildInputs = [ aiohttp ];
 
   # Requires network access
   doCheck = false;
diff --git a/pkgs/development/python-modules/aioimaplib/default.nix b/pkgs/development/python-modules/aioimaplib/default.nix
index 84020ba7ac54..2dc7dd057e4f 100644
--- a/pkgs/development/python-modules/aioimaplib/default.nix
+++ b/pkgs/development/python-modules/aioimaplib/default.nix
@@ -1,6 +1,5 @@
 { lib
 , pythonOlder
-, pythonAtLeast
 , asynctest
 , buildPythonPackage
 , docutils
@@ -19,8 +18,6 @@ buildPythonPackage rec {
   version = "1.0.1";
   format = "setuptools";
 
-  disabled = pythonOlder "3.5";
-
   src = fetchFromGitHub {
     owner = "bamthomas";
     repo = pname;
diff --git a/pkgs/development/python-modules/aiolip/default.nix b/pkgs/development/python-modules/aiolip/default.nix
index d09efdf7866b..2678b5d5e4c9 100644
--- a/pkgs/development/python-modules/aiolip/default.nix
+++ b/pkgs/development/python-modules/aiolip/default.nix
@@ -2,14 +2,12 @@
 , buildPythonPackage
 , fetchFromGitHub
 , pytestCheckHook
-, pythonOlder
 }:
 
 buildPythonPackage rec {
   pname = "aiolip";
   version = "1.1.6";
   format = "setuptools";
-  disabled = pythonOlder "3.5";
 
   src = fetchFromGitHub {
     owner = "bdraco";
diff --git a/pkgs/development/python-modules/aioprocessing/default.nix b/pkgs/development/python-modules/aioprocessing/default.nix
index 4a66a8f35d02..e404f2ec849e 100644
--- a/pkgs/development/python-modules/aioprocessing/default.nix
+++ b/pkgs/development/python-modules/aioprocessing/default.nix
@@ -2,7 +2,6 @@
 , buildPythonPackage
 , fetchPypi
 , flit-core
-, pythonOlder
 }:
 
 buildPythonPackage rec {
@@ -10,8 +9,6 @@ buildPythonPackage rec {
   version = "2.0.1";
   format = "pyproject";
 
-  disabled = pythonOlder "3.5";
-
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-/gHHsaOMeBaGEdMEDnPZMDbDt8imSdY23J7Xo7ybG6I=";
diff --git a/pkgs/development/python-modules/aioresponses/default.nix b/pkgs/development/python-modules/aioresponses/default.nix
index 6cbcad24bdc4..a9409e5dda31 100644
--- a/pkgs/development/python-modules/aioresponses/default.nix
+++ b/pkgs/development/python-modules/aioresponses/default.nix
@@ -1,7 +1,6 @@
 { lib
 , buildPythonPackage
 , fetchPypi
-, pythonOlder
 
 # build-system
 , pbr
@@ -20,8 +19,6 @@ buildPythonPackage rec {
   version = "0.7.6";
   pyproject = true;
 
-  disabled = pythonOlder "3.5";
-
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-95XZ29otYXdIQOfjL1Nm9FdS0a3Bt0yTYq/QFylsfuE=";
diff --git a/pkgs/development/python-modules/async-generator/default.nix b/pkgs/development/python-modules/async-generator/default.nix
index 92c281580d9e..2de1eaeccacb 100644
--- a/pkgs/development/python-modules/async-generator/default.nix
+++ b/pkgs/development/python-modules/async-generator/default.nix
@@ -2,7 +2,6 @@
 , buildPythonPackage
 , fetchPypi
 , pythonAtLeast
-, pythonOlder
 , pytestCheckHook
 }:
 
@@ -11,8 +10,6 @@ buildPythonPackage rec {
   version = "1.10";
   format = "setuptools";
 
-  disabled = pythonOlder "3.5";
-
   src = fetchPypi {
     pname = "async_generator";
     inherit version;
diff --git a/pkgs/development/python-modules/base58/default.nix b/pkgs/development/python-modules/base58/default.nix
index 020f103851cb..3bedcd020bd1 100644
--- a/pkgs/development/python-modules/base58/default.nix
+++ b/pkgs/development/python-modules/base58/default.nix
@@ -3,14 +3,12 @@
 , fetchPypi
 , pyhamcrest
 , pytestCheckHook
-, pythonOlder
 }:
 
 buildPythonPackage rec {
   pname = "base58";
   version = "2.1.1";
   format = "setuptools";
-  disabled = pythonOlder "3.5";
 
   src = fetchPypi {
     inherit pname version;
diff --git a/pkgs/development/python-modules/bech32/default.nix b/pkgs/development/python-modules/bech32/default.nix
index 37a120a042c3..b1ec59fc1b6a 100644
--- a/pkgs/development/python-modules/bech32/default.nix
+++ b/pkgs/development/python-modules/bech32/default.nix
@@ -1,16 +1,12 @@
 { lib
 , buildPythonPackage
 , fetchPypi
-, pytestCheckHook
-, pythonOlder
 }:
 buildPythonPackage rec {
   pname = "bech32";
   version = "1.2.0";
   format = "setuptools";
 
-  disabled = pythonOlder "3.5";
-
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-fW24IUYDvXhx/PpsCCbvaLhbCr2Q+iHChanF4h0r2Jk=";
diff --git a/pkgs/development/python-modules/boltztrap2/default.nix b/pkgs/development/python-modules/boltztrap2/default.nix
index f53d49af8d51..db416a568893 100644
--- a/pkgs/development/python-modules/boltztrap2/default.nix
+++ b/pkgs/development/python-modules/boltztrap2/default.nix
@@ -7,8 +7,6 @@
 , matplotlib
 , ase
 , netcdf4
-, pytest
-, pythonOlder
 , cython
 , cmake
 }:
@@ -18,8 +16,6 @@ buildPythonPackage rec {
   version = "24.1.1";
   format = "setuptools";
 
-  disabled = pythonOlder "3.5";
-
   src = fetchPypi {
     pname = "BoltzTraP2";
     inherit version;
diff --git a/pkgs/development/python-modules/bugsnag/default.nix b/pkgs/development/python-modules/bugsnag/default.nix
index c4afcb6935b2..76debe4400b5 100644
--- a/pkgs/development/python-modules/bugsnag/default.nix
+++ b/pkgs/development/python-modules/bugsnag/default.nix
@@ -3,7 +3,6 @@
 , buildPythonPackage
 , fetchPypi
 , flask
-, pythonOlder
 , webob
 }:
 
@@ -12,8 +11,6 @@ buildPythonPackage rec {
   version = "4.7.0";
   format = "setuptools";
 
-  disabled = pythonOlder "3.5";
-
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-+w0lI2goXYnfX2KB+DNFPXl6UCOhg5o17zggalyYXr8=";
diff --git a/pkgs/development/python-modules/calver/default.nix b/pkgs/development/python-modules/calver/default.nix
index 4b400f218739..695a944060be 100644
--- a/pkgs/development/python-modules/calver/default.nix
+++ b/pkgs/development/python-modules/calver/default.nix
@@ -12,7 +12,7 @@ let
     version = "2022.06.26";
     format = "setuptools";
 
-    disabled = pythonOlder "3.5";
+    disabled = pythonOlder "3.7";
 
     src = fetchFromGitHub {
       owner = "di";
diff --git a/pkgs/development/python-modules/cement/default.nix b/pkgs/development/python-modules/cement/default.nix
index cc71268dee0b..b907e4705a98 100644
--- a/pkgs/development/python-modules/cement/default.nix
+++ b/pkgs/development/python-modules/cement/default.nix
@@ -9,7 +9,7 @@ buildPythonPackage rec {
   version = "3.0.10";
   format = "setuptools";
 
-  disabled = pythonOlder "3.5";
+  disabled = pythonOlder "3.8";
 
   src = fetchPypi {
     inherit pname version;
diff --git a/pkgs/development/python-modules/charset-normalizer/default.nix b/pkgs/development/python-modules/charset-normalizer/default.nix
index 2a6a13dc0bf8..639110953464 100644
--- a/pkgs/development/python-modules/charset-normalizer/default.nix
+++ b/pkgs/development/python-modules/charset-normalizer/default.nix
@@ -12,7 +12,7 @@ buildPythonPackage rec {
   version = "3.3.2";
   format = "setuptools";
 
-  disabled = pythonOlder "3.5";
+  disabled = pythonOlder "3.7";
 
   src = fetchFromGitHub {
     owner = "Ousret";
diff --git a/pkgs/development/python-modules/clifford/default.nix b/pkgs/development/python-modules/clifford/default.nix
index 6a590af483a7..8ecbf662f4f3 100644
--- a/pkgs/development/python-modules/clifford/default.nix
+++ b/pkgs/development/python-modules/clifford/default.nix
@@ -1,7 +1,6 @@
 { lib
 , buildPythonPackage
 , fetchPypi
-, pythonOlder
 , h5py
 , ipython
 , numba
@@ -17,8 +16,6 @@ buildPythonPackage rec {
   version = "1.4.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.5";
-
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-eVE8FrD0YHoRreY9CrNb8v4v4KrG83ZU0oFz+V+p+Q0=";
diff --git a/pkgs/development/python-modules/coverage/default.nix b/pkgs/development/python-modules/coverage/default.nix
index 43919f97fc2f..809f0231510b 100644
--- a/pkgs/development/python-modules/coverage/default.nix
+++ b/pkgs/development/python-modules/coverage/default.nix
@@ -2,7 +2,6 @@
 , buildPythonPackage
 , fetchPypi
 , mock
-, pythonOlder
 , setuptools
 }:
 
@@ -11,9 +10,6 @@ buildPythonPackage rec {
   version = "7.4.4";
   pyproject = true;
 
-  # uses f strings
-  disabled = pythonOlder "3.5";
-
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-yQHfg9CXZJ4lfoA74iWSrt/VGC8Hs8yH1kC7ua/VD0k=";
diff --git a/pkgs/development/python-modules/crc32c/default.nix b/pkgs/development/python-modules/crc32c/default.nix
index 66d77756f780..56aea0e3418a 100644
--- a/pkgs/development/python-modules/crc32c/default.nix
+++ b/pkgs/development/python-modules/crc32c/default.nix
@@ -1,12 +1,10 @@
-{ lib, buildPythonPackage, fetchFromGitHub, pythonOlder, pytestCheckHook }:
+{ lib, buildPythonPackage, fetchFromGitHub, pytestCheckHook }:
 
 buildPythonPackage rec {
   version = "2.3.post0";
   pname = "crc32c";
   format = "setuptools";
 
-  disabled = pythonOlder "3.5";
-
   src = fetchFromGitHub {
     owner = "ICRAR";
     repo = pname;
diff --git a/pkgs/development/python-modules/cssselect2/default.nix b/pkgs/development/python-modules/cssselect2/default.nix
index 9b58da4fdb21..e1a01d181473 100644
--- a/pkgs/development/python-modules/cssselect2/default.nix
+++ b/pkgs/development/python-modules/cssselect2/default.nix
@@ -1,7 +1,6 @@
 { lib
 , buildPythonPackage
 , flit-core
-, pythonOlder
 , fetchPypi
 , tinycss2
 , pytestCheckHook
@@ -11,7 +10,6 @@ buildPythonPackage rec {
   pname = "cssselect2";
   version = "0.7.0";
   format = "pyproject";
-  disabled = pythonOlder "3.5";
 
   src = fetchPypi {
     inherit pname version;
diff --git a/pkgs/development/python-modules/debian/default.nix b/pkgs/development/python-modules/debian/default.nix
index 70b33cfa7a3b..59e8556e48d8 100644
--- a/pkgs/development/python-modules/debian/default.nix
+++ b/pkgs/development/python-modules/debian/default.nix
@@ -1,6 +1,5 @@
 { lib
 , buildPythonPackage
-, pythonOlder
 , fetchPypi
 , chardet
 }:
@@ -10,8 +9,6 @@ buildPythonPackage rec {
   version = "0.1.49";
   format = "setuptools";
 
-  disabled = pythonOlder "3.5";
-
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-jPZ3ow28tL56mVNsF+ETCKgnpNIgKNxZpn9sbdPw9Yw=";
diff --git a/pkgs/development/python-modules/distorm3/default.nix b/pkgs/development/python-modules/distorm3/default.nix
index 0471855b79d3..3d4cd0028f0b 100644
--- a/pkgs/development/python-modules/distorm3/default.nix
+++ b/pkgs/development/python-modules/distorm3/default.nix
@@ -1,7 +1,6 @@
 { lib
 , buildPythonPackage
 , fetchFromGitHub
-, pythonOlder
 , pytestCheckHook
 , yasm
 }:
@@ -11,8 +10,6 @@ buildPythonPackage rec {
   version = "3.5.2";
   format = "setuptools";
 
-  disabled = pythonOlder "3.5";
-
   src = fetchFromGitHub {
     owner = "gdabah";
     repo = "distorm";
diff --git a/pkgs/development/python-modules/django-haystack/default.nix b/pkgs/development/python-modules/django-haystack/default.nix
index d9d6fb8ecd6f..3b7e72f0724d 100644
--- a/pkgs/development/python-modules/django-haystack/default.nix
+++ b/pkgs/development/python-modules/django-haystack/default.nix
@@ -1,6 +1,5 @@
 { lib
 , buildPythonPackage
-, pythonOlder
 , fetchPypi
 
 # build dependencies
@@ -25,8 +24,6 @@ buildPythonPackage rec {
   version = "3.2.1";
   format = "pyproject";
 
-  disabled = pythonOlder "3.5";
-
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-l+MZeu/CJf5AW28XYAolNL+CfLTWdDEwwgvBoG9yk6Q=";
diff --git a/pkgs/development/python-modules/django-modelcluster/default.nix b/pkgs/development/python-modules/django-modelcluster/default.nix
index 6d8776a9528f..6dc31c2661fb 100644
--- a/pkgs/development/python-modules/django-modelcluster/default.nix
+++ b/pkgs/development/python-modules/django-modelcluster/default.nix
@@ -1,7 +1,6 @@
 { lib
 , buildPythonPackage
 , fetchFromGitHub
-, pythonOlder
 
 # dependencies
 , django
@@ -20,8 +19,6 @@ buildPythonPackage rec {
   version = "6.3";
   format = "setuptools";
 
-  disabled = pythonOlder "3.5";
-
   src = fetchFromGitHub {
     owner = "wagtail";
     repo = "django-modelcluster";
diff --git a/pkgs/development/python-modules/django-timezone-field/default.nix b/pkgs/development/python-modules/django-timezone-field/default.nix
index cfca863be096..2d12e1b76850 100644
--- a/pkgs/development/python-modules/django-timezone-field/default.nix
+++ b/pkgs/development/python-modules/django-timezone-field/default.nix
@@ -14,7 +14,8 @@
 buildPythonPackage rec {
   pname = "django-timezone-field";
   version = "5.1";
-  disabled = pythonOlder "3.5";
+  disabled = pythonOlder "3.7";
+
   format = "pyproject";
 
   src = fetchFromGitHub {
diff --git a/pkgs/development/python-modules/dllogger/default.nix b/pkgs/development/python-modules/dllogger/default.nix
index 2ae7bd683e01..42b2841c6e65 100644
--- a/pkgs/development/python-modules/dllogger/default.nix
+++ b/pkgs/development/python-modules/dllogger/default.nix
@@ -1,7 +1,6 @@
 { lib
 , buildPythonPackage
 , fetchFromGitHub
-, pythonOlder
 , setuptools
 , wheel
 }:
@@ -11,8 +10,6 @@ buildPythonPackage rec {
   version = "1.0.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.5";
-
   src = fetchFromGitHub {
     owner = "NVIDIA";
     repo = "dllogger";
diff --git a/pkgs/development/python-modules/dpcontracts/default.nix b/pkgs/development/python-modules/dpcontracts/default.nix
index 5a6491b7ee09..aa1ab895b13c 100644
--- a/pkgs/development/python-modules/dpcontracts/default.nix
+++ b/pkgs/development/python-modules/dpcontracts/default.nix
@@ -1,6 +1,5 @@
 { lib
 , buildPythonPackage
-, pythonOlder
 , fetchFromGitHub
 }:
 
@@ -8,7 +7,6 @@ buildPythonPackage rec {
   pname = "dpcontracts";
   version = "unstable-2018-11-20";
   format = "setuptools";
-  disabled = pythonOlder "3.5";
 
   src = fetchFromGitHub {
     owner = "deadpixi";
diff --git a/pkgs/development/python-modules/eth-hash/default.nix b/pkgs/development/python-modules/eth-hash/default.nix
index 991bd28aff18..f77961560eb9 100644
--- a/pkgs/development/python-modules/eth-hash/default.nix
+++ b/pkgs/development/python-modules/eth-hash/default.nix
@@ -12,7 +12,7 @@ buildPythonPackage rec {
   pname = "eth-hash";
   version = "0.5.2";
   format = "setuptools";
-  disabled = pythonOlder "3.5";
+  disabled = pythonOlder "3.8";
 
   src = fetchFromGitHub {
     owner = "ethereum";
diff --git a/pkgs/development/python-modules/ezdxf/default.nix b/pkgs/development/python-modules/ezdxf/default.nix
index 3619db37b812..619c38873e21 100644
--- a/pkgs/development/python-modules/ezdxf/default.nix
+++ b/pkgs/development/python-modules/ezdxf/default.nix
@@ -1,6 +1,5 @@
 { lib
 , buildPythonPackage
-, pythonOlder
 , fetchFromGitHub
 , pyparsing
 , typing-extensions
@@ -12,8 +11,6 @@ buildPythonPackage rec {
   pname = "ezdxf";
   format = "setuptools";
 
-  disabled = pythonOlder "3.5";
-
   src = fetchFromGitHub {
     owner = "mozman";
     repo = "ezdxf";
diff --git a/pkgs/development/python-modules/falcon/default.nix b/pkgs/development/python-modules/falcon/default.nix
index 51f9bfd79a35..d3e0c0893cb1 100644
--- a/pkgs/development/python-modules/falcon/default.nix
+++ b/pkgs/development/python-modules/falcon/default.nix
@@ -31,7 +31,6 @@ buildPythonPackage rec {
   pname = "falcon";
   version = "3.1.3";
   format = "pyproject";
-  disabled = pythonOlder "3.5";
 
   src = fetchFromGitHub {
     owner = "falconry";
diff --git a/pkgs/development/python-modules/fastimport/default.nix b/pkgs/development/python-modules/fastimport/default.nix
index 904aac3069c6..e12ed2615b01 100644
--- a/pkgs/development/python-modules/fastimport/default.nix
+++ b/pkgs/development/python-modules/fastimport/default.nix
@@ -1,5 +1,4 @@
 { lib
-, pythonOlder
 , buildPythonPackage
 , fetchPypi
 , unittestCheckHook
@@ -10,8 +9,6 @@ buildPythonPackage rec {
   version = "0.9.14";
   format = "setuptools";
 
-  disabled = pythonOlder "3.5";
-
   src = fetchPypi {
     inherit pname version;
     sha256 = "6ac99dda4e7b0b3ae831507b6d0094802e6dd95891feafde8cc5c405b6c149ca";
diff --git a/pkgs/development/python-modules/finvizfinance/default.nix b/pkgs/development/python-modules/finvizfinance/default.nix
index a953795b8663..946a46510a9b 100644
--- a/pkgs/development/python-modules/finvizfinance/default.nix
+++ b/pkgs/development/python-modules/finvizfinance/default.nix
@@ -1,6 +1,5 @@
 { lib
 , buildPythonPackage
-, pythonOlder
 , fetchFromGitHub
 , beautifulsoup4
 , datetime
@@ -16,8 +15,6 @@ buildPythonPackage rec {
   version = "0.14.7";
   format = "setuptools";
 
-  disabled = pythonOlder "3.5";
-
   src = fetchFromGitHub {
     owner = "lit26";
     repo = "finvizfinance";
diff --git a/pkgs/development/python-modules/foobot-async/default.nix b/pkgs/development/python-modules/foobot-async/default.nix
index 50029f232a1c..8a70901759b9 100644
--- a/pkgs/development/python-modules/foobot-async/default.nix
+++ b/pkgs/development/python-modules/foobot-async/default.nix
@@ -1,6 +1,5 @@
 { lib
 , buildPythonPackage
-, pythonOlder
 , fetchPypi
 , aiohttp
 , async-timeout
@@ -13,8 +12,6 @@ buildPythonPackage rec {
   version = "1.0.0";
   format = "setuptools";
 
-  disabled = pythonOlder "3.5";
-
   src = fetchPypi {
     pname = "foobot_async";
     inherit version;
diff --git a/pkgs/development/python-modules/git-filter-repo/default.nix b/pkgs/development/python-modules/git-filter-repo/default.nix
index fa0fa0148b8d..216e3b7d2d47 100644
--- a/pkgs/development/python-modules/git-filter-repo/default.nix
+++ b/pkgs/development/python-modules/git-filter-repo/default.nix
@@ -4,7 +4,6 @@
 , fetchPypi
 , fetchpatch
 , installShellFiles
-, pythonOlder
 , setuptools-scm
 , writeScript
 }:
@@ -15,8 +14,6 @@ buildPythonPackage rec {
   docs_version = "01ead411966a83dfcfb35f9d2e8a9f7f215eaa65";
   pyproject = true;
 
-  disabled = pythonOlder "3.5";
-
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-/hdT4Y8L1tPJtXhoyAEa59BWpuurcGcGOWoV71MScl4=";
diff --git a/pkgs/development/python-modules/googlemaps/default.nix b/pkgs/development/python-modules/googlemaps/default.nix
index d2e67e4676e7..1124f6a7145f 100644
--- a/pkgs/development/python-modules/googlemaps/default.nix
+++ b/pkgs/development/python-modules/googlemaps/default.nix
@@ -3,7 +3,6 @@
 , fetchFromGitHub
 , pytest-cov
 , pytestCheckHook
-, pythonOlder
 , requests
 , responses
 }:
@@ -13,8 +12,6 @@ buildPythonPackage rec {
   version = "4.10.0";
   format = "setuptools";
 
-  disabled = pythonOlder "3.5";
-
   src = fetchFromGitHub {
     owner = "googlemaps";
     repo = "google-maps-services-python";
diff --git a/pkgs/development/python-modules/gunicorn/default.nix b/pkgs/development/python-modules/gunicorn/default.nix
index ec2ed2aaf63d..4b771d8b1871 100644
--- a/pkgs/development/python-modules/gunicorn/default.nix
+++ b/pkgs/development/python-modules/gunicorn/default.nix
@@ -1,7 +1,6 @@
 { lib
 , buildPythonPackage
 , fetchFromGitHub
-, pythonOlder
 
 # build-system
 , setuptools
@@ -23,8 +22,6 @@ buildPythonPackage rec {
   version = "21.2.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.5";
-
   src = fetchFromGitHub {
     owner = "benoitc";
     repo = "gunicorn";
diff --git a/pkgs/development/python-modules/hickle/default.nix b/pkgs/development/python-modules/hickle/default.nix
index ec802955c0d3..b1dba6c46762 100644
--- a/pkgs/development/python-modules/hickle/default.nix
+++ b/pkgs/development/python-modules/hickle/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   fetchPypi,
-  pythonOlder,
   h5py,
   numpy,
   dill,
@@ -18,8 +17,6 @@ buildPythonPackage rec {
   version = "5.0.3";
   pyproject = true;
 
-  disabled = pythonOlder "3.5";
-
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-An5RzK0nnRaBI6JEUl5shLrA22RgWzEbC9NJiRvgxT4=";
diff --git a/pkgs/development/python-modules/hjson/default.nix b/pkgs/development/python-modules/hjson/default.nix
index 46ae9f518a34..bf9c154410e5 100644
--- a/pkgs/development/python-modules/hjson/default.nix
+++ b/pkgs/development/python-modules/hjson/default.nix
@@ -5,7 +5,6 @@
   makeWrapper,
   pytestCheckHook,
   python,
-  pythonOlder,
   setuptools,
 }:
 
@@ -14,8 +13,6 @@ buildPythonPackage rec {
   version = "3.0.2";
   pyproject = true;
 
-  disabled = pythonOlder "3.5";
-
   src = fetchFromGitHub {
     owner = "hjson";
     repo = "hjson-py";
diff --git a/pkgs/development/python-modules/imap-tools/default.nix b/pkgs/development/python-modules/imap-tools/default.nix
index 6f9182bc1220..ee7e90faa6bf 100644
--- a/pkgs/development/python-modules/imap-tools/default.nix
+++ b/pkgs/development/python-modules/imap-tools/default.nix
@@ -1,6 +1,5 @@
 { lib
 , buildPythonPackage
-, pythonOlder
 , fetchFromGitHub
 , pytestCheckHook
 }:
@@ -9,8 +8,6 @@ buildPythonPackage rec {
   pname = "imap-tools";
   version = "1.5.0";
 
-  disabled = pythonOlder "3.5";
-
   format = "setuptools";
 
   src = fetchFromGitHub {
diff --git a/pkgs/development/python-modules/ipympl/default.nix b/pkgs/development/python-modules/ipympl/default.nix
index b25f5fd58ae3..bb8e5343e0fe 100644
--- a/pkgs/development/python-modules/ipympl/default.nix
+++ b/pkgs/development/python-modules/ipympl/default.nix
@@ -1,6 +1,5 @@
 { lib
 , buildPythonPackage
-, pythonOlder
 , fetchPypi
 , ipykernel
 , ipython-genutils
@@ -16,8 +15,6 @@ buildPythonPackage rec {
   version = "0.9.4";
   format = "wheel";
 
-  disabled = pythonOlder "3.5";
-
   src = fetchPypi {
     inherit pname version format;
     hash = "sha256-WwwIxvT26mVbpYI5NjRXwQ+5IVV/UDjBpG20RX1taw4=";
diff --git a/pkgs/development/python-modules/jupyter-telemetry/default.nix b/pkgs/development/python-modules/jupyter-telemetry/default.nix
index f7efc0a1598c..eac6d49b3936 100644
--- a/pkgs/development/python-modules/jupyter-telemetry/default.nix
+++ b/pkgs/development/python-modules/jupyter-telemetry/default.nix
@@ -1,7 +1,6 @@
 { lib
 , buildPythonPackage
 , fetchPypi
-, pythonOlder
 , python-json-logger
 , jsonschema
 , ruamel-yaml
@@ -11,7 +10,6 @@
 buildPythonPackage rec {
   pname = "jupyter_telemetry";
   version = "0.1.0";
-  disabled = pythonOlder "3.5";
 
   src = fetchPypi {
     inherit pname version;
diff --git a/pkgs/development/python-modules/keyrings-cryptfile/default.nix b/pkgs/development/python-modules/keyrings-cryptfile/default.nix
index 1621bcb30d95..05a0fc465005 100644
--- a/pkgs/development/python-modules/keyrings-cryptfile/default.nix
+++ b/pkgs/development/python-modules/keyrings-cryptfile/default.nix
@@ -5,7 +5,6 @@
 , keyring
 , pycryptodome
 , pytestCheckHook
-, pythonOlder
 }:
 
 buildPythonPackage rec {
@@ -13,8 +12,6 @@ buildPythonPackage rec {
   version = "1.3.9";
   format = "setuptools";
 
-  disabled = pythonOlder "3.5";
-
   src = fetchPypi {
     pname = "keyrings.cryptfile";
     inherit version;
diff --git a/pkgs/development/python-modules/lime/default.nix b/pkgs/development/python-modules/lime/default.nix
index a3296f09c52c..f15f25e7c882 100644
--- a/pkgs/development/python-modules/lime/default.nix
+++ b/pkgs/development/python-modules/lime/default.nix
@@ -10,7 +10,6 @@
 , scikit-image
 
 , pytestCheckHook
-, pythonOlder
 }:
 
 buildPythonPackage rec {
@@ -18,8 +17,6 @@ buildPythonPackage rec {
   version = "0.2.0.1";
   format = "setuptools";
 
-  disabled = pythonOlder "3.5";
-
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-dpYOTwVf61Pom1AiODuvyHtj8lusYmWYSwozPRpX94E=";
diff --git a/pkgs/development/python-modules/logfury/default.nix b/pkgs/development/python-modules/logfury/default.nix
index 9909ab410675..d2807d739f4c 100644
--- a/pkgs/development/python-modules/logfury/default.nix
+++ b/pkgs/development/python-modules/logfury/default.nix
@@ -3,7 +3,6 @@
 , fetchPypi
 , setuptools-scm
 , pytestCheckHook
-, pythonOlder
 , testfixtures
 }:
 
@@ -12,8 +11,6 @@ buildPythonPackage rec {
   version = "1.0.1";
   format = "setuptools";
 
-  disabled = pythonOlder "3.5";
-
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-EwpdrOq5rVNJJCUt33BIKqLJZmKzo4JafTCYHQO3aiY=";
diff --git a/pkgs/development/python-modules/lz4/default.nix b/pkgs/development/python-modules/lz4/default.nix
index cf1ac6294499..7657efd5f106 100644
--- a/pkgs/development/python-modules/lz4/default.nix
+++ b/pkgs/development/python-modules/lz4/default.nix
@@ -5,7 +5,6 @@
 , psutil
 , pytestCheckHook
 , python
-, pythonOlder
 , setuptools
 , setuptools-scm
 }:
@@ -15,8 +14,6 @@ buildPythonPackage rec {
   version = "4.3.3";
   pyproject = true;
 
-  disabled = pythonOlder "3.5";
-
   # get full repository in order to run tests
   src = fetchFromGitHub {
     owner = "python-lz4";
diff --git a/pkgs/development/python-modules/markdown2/default.nix b/pkgs/development/python-modules/markdown2/default.nix
index 1c375523ae60..cfb5d24aa1c1 100644
--- a/pkgs/development/python-modules/markdown2/default.nix
+++ b/pkgs/development/python-modules/markdown2/default.nix
@@ -3,7 +3,6 @@
 , fetchFromGitHub
 , python
 , pygments
-, pythonOlder
 , wavedrom
 }:
 
@@ -12,8 +11,6 @@ buildPythonPackage rec {
   version = "2.4.10";
   format = "setuptools";
 
-  disabled = pythonOlder "3.5";
-
   # PyPI does not contain tests, so using GitHub instead.
   src = fetchFromGitHub {
     owner = "trentm";
diff --git a/pkgs/development/python-modules/mat2/default.nix b/pkgs/development/python-modules/mat2/default.nix
index fe627c8b99d5..12dd3adc5ee6 100644
--- a/pkgs/development/python-modules/mat2/default.nix
+++ b/pkgs/development/python-modules/mat2/default.nix
@@ -2,7 +2,6 @@
 , stdenv
 , buildPythonPackage
 , pytestCheckHook
-, pythonOlder
 , fetchFromGitLab
 , substituteAll
 , bubblewrap
@@ -25,8 +24,6 @@ buildPythonPackage rec {
   pname = "mat2";
   version = "0.13.4";
 
-  disabled = pythonOlder "3.5";
-
   format = "setuptools";
 
   src = fetchFromGitLab {
diff --git a/pkgs/development/python-modules/mattermostdriver/default.nix b/pkgs/development/python-modules/mattermostdriver/default.nix
index 2089569f9b77..738608446a22 100644
--- a/pkgs/development/python-modules/mattermostdriver/default.nix
+++ b/pkgs/development/python-modules/mattermostdriver/default.nix
@@ -1,7 +1,6 @@
 { lib
 , buildPythonPackage
 , fetchPypi
-, pythonOlder
 , websockets
 , requests
 }:
@@ -11,8 +10,6 @@ buildPythonPackage rec {
   version = "7.3.2";
   format = "setuptools";
 
-  disabled = pythonOlder "3.5";
-
   src = fetchPypi {
     inherit pname version;
     sha256 = "2e4d7b4a17d3013e279c6f993746ea18cd60b45d8fa3be24f47bc2de22b9b3b4";
diff --git a/pkgs/development/python-modules/meeko/default.nix b/pkgs/development/python-modules/meeko/default.nix
index 14162af458fc..503020067efd 100644
--- a/pkgs/development/python-modules/meeko/default.nix
+++ b/pkgs/development/python-modules/meeko/default.nix
@@ -4,7 +4,6 @@
 , fetchpatch
 , numpy
 , pytestCheckHook
-, pythonOlder
 , rdkit
 , scipy
 }:
@@ -14,8 +13,6 @@ buildPythonPackage rec {
   version = "0.5.0";
   format = "setuptools";
 
-  disabled = pythonOlder "3.5";
-
   src = fetchFromGitHub {
     owner = "forlilab";
     repo = "Meeko";
diff --git a/pkgs/development/python-modules/mmcif-pdbx/default.nix b/pkgs/development/python-modules/mmcif-pdbx/default.nix
index 05d43d54f25d..ec7b0ea26d6d 100644
--- a/pkgs/development/python-modules/mmcif-pdbx/default.nix
+++ b/pkgs/development/python-modules/mmcif-pdbx/default.nix
@@ -1,7 +1,6 @@
 { lib
 , buildPythonPackage
 , fetchFromGitHub
-, pythonOlder
 , setuptools
 , pytestCheckHook
 }:
@@ -11,8 +10,6 @@ buildPythonPackage rec {
   version = "2.0.1";
   format = "pyproject";
 
-  disabled = pythonOlder "3.5";
-
   src = fetchFromGitHub {
     owner = "Electrostatics";
     repo = "mmcif_pdbx";
diff --git a/pkgs/development/python-modules/mortgage/default.nix b/pkgs/development/python-modules/mortgage/default.nix
index ebe5b55b1dba..929fd1f40c81 100644
--- a/pkgs/development/python-modules/mortgage/default.nix
+++ b/pkgs/development/python-modules/mortgage/default.nix
@@ -2,7 +2,6 @@
 , buildPythonPackage
 , fetchPypi
 , pytestCheckHook
-, pythonOlder
 }:
 
 buildPythonPackage rec {
@@ -21,8 +20,6 @@ buildPythonPackage rec {
 
   doCheck = false; # No tests in sdist
 
-  disabled = pythonOlder "3.5";
-
   meta = {
     description = "Mortgage calculator";
     license = lib.licenses.mit;
diff --git a/pkgs/development/python-modules/moviepy/default.nix b/pkgs/development/python-modules/moviepy/default.nix
index 65f35e85a0f1..0020a51dd00a 100644
--- a/pkgs/development/python-modules/moviepy/default.nix
+++ b/pkgs/development/python-modules/moviepy/default.nix
@@ -1,7 +1,6 @@
 { lib
 , buildPythonPackage
 , fetchPypi
-, pythonOlder
 , numpy
 , decorator
 , imageio
@@ -23,8 +22,6 @@ buildPythonPackage rec {
   version = "1.0.3";
   format = "setuptools";
 
-  disabled = pythonOlder "3.5";
-
   src = fetchPypi {
     inherit pname version;
     sha256 = "2884e35d1788077db3ff89e763c5ba7bfddbd7ae9108c9bc809e7ba58fa433f5";
diff --git a/pkgs/development/python-modules/msgraph-core/default.nix b/pkgs/development/python-modules/msgraph-core/default.nix
index f8ee81afbac2..7a65b6f29753 100644
--- a/pkgs/development/python-modules/msgraph-core/default.nix
+++ b/pkgs/development/python-modules/msgraph-core/default.nix
@@ -1,6 +1,5 @@
 { lib
 , buildPythonPackage
-, pythonOlder
 , fetchFromGitHub
 , setuptools
 , httpx
@@ -18,9 +17,6 @@ buildPythonPackage rec {
   version = "1.0.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.5";
-
-
   src = fetchFromGitHub {
     owner = "microsoftgraph";
     repo = "msgraph-sdk-python-core";
diff --git a/pkgs/development/python-modules/mypy/extensions.nix b/pkgs/development/python-modules/mypy/extensions.nix
index e8622b84eb7c..1f70b66bb168 100644
--- a/pkgs/development/python-modules/mypy/extensions.nix
+++ b/pkgs/development/python-modules/mypy/extensions.nix
@@ -1,10 +1,8 @@
 { lib
 , fetchFromGitHub
 , buildPythonPackage
-, typing
 , pytestCheckHook
 , pythonAtLeast
-, pythonOlder
 }:
 
 buildPythonPackage rec {
@@ -18,8 +16,6 @@ buildPythonPackage rec {
     hash = "sha256-gOfHC6dUeBE7SsWItpUHHIxW3wzhPM5SuGW1U8P7DD0=";
   };
 
-  propagatedBuildInputs = lib.optional (pythonOlder "3.5") typing;
-
   # make the testsuite run with pytest, so we can disable individual tests
   nativeCheckInputs = [
     pytestCheckHook
diff --git a/pkgs/development/python-modules/od/default.nix b/pkgs/development/python-modules/od/default.nix
index 510d042e7296..a5e556a27ef8 100644
--- a/pkgs/development/python-modules/od/default.nix
+++ b/pkgs/development/python-modules/od/default.nix
@@ -1,7 +1,6 @@
 { lib
 , buildPythonPackage
 , fetchPypi
-, pythonOlder
 , repeated-test
 }:
 
@@ -10,8 +9,6 @@ buildPythonPackage rec {
   version = "2.0.2";
   format = "setuptools";
 
-  disabled = pythonOlder "3.5";
-
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-uGkj2Z8mLg51IV+FOqwZl1hT7zVyjmD1CcY/VbH4tKk=";
diff --git a/pkgs/development/python-modules/openhomedevice/default.nix b/pkgs/development/python-modules/openhomedevice/default.nix
index 2e7ddf92a1d6..e270707daa01 100644
--- a/pkgs/development/python-modules/openhomedevice/default.nix
+++ b/pkgs/development/python-modules/openhomedevice/default.nix
@@ -5,7 +5,6 @@
 , fetchFromGitHub
 , lxml
 , pytestCheckHook
-, pythonOlder
 }:
 
 buildPythonPackage rec {
@@ -13,8 +12,6 @@ buildPythonPackage rec {
   version = "2.2";
   format = "setuptools";
 
-  disabled = pythonOlder "3.5";
-
   src = fetchFromGitHub {
     owner = "bazwilliams";
     repo = pname;
diff --git a/pkgs/development/python-modules/pathlib2/default.nix b/pkgs/development/python-modules/pathlib2/default.nix
index ab1948005fe8..6489f8c718ac 100644
--- a/pkgs/development/python-modules/pathlib2/default.nix
+++ b/pkgs/development/python-modules/pathlib2/default.nix
@@ -2,10 +2,7 @@
 , buildPythonPackage
 , fetchPypi
 , six
-, pythonOlder
-, scandir ? null
 , glibcLocales
-, typing
 }:
 
 buildPythonPackage rec {
@@ -18,8 +15,7 @@ buildPythonPackage rec {
     hash = "sha256-n+DtrYmLg8DD4ZnIQrJ+0hZkXS4Xd1ey3Wc4TUETxkE=";
   };
 
-  propagatedBuildInputs = [ six ]
-    ++ lib.optionals (pythonOlder "3.5") [ scandir typing ];
+  propagatedBuildInputs = [ six ];
   nativeCheckInputs = [ glibcLocales ];
 
   preCheck = ''
diff --git a/pkgs/development/python-modules/periodiq/default.nix b/pkgs/development/python-modules/periodiq/default.nix
index 2d14561d120d..9db12df71c7f 100644
--- a/pkgs/development/python-modules/periodiq/default.nix
+++ b/pkgs/development/python-modules/periodiq/default.nix
@@ -1,6 +1,5 @@
 { lib
 , buildPythonPackage
-, pythonOlder
 , fetchFromGitLab
 , poetry-core
 , dramatiq
@@ -15,8 +14,6 @@ buildPythonPackage rec {
   version = "0.12.1";
   format = "pyproject";
 
-  disabled = pythonOlder "3.5";
-
   src = fetchFromGitLab {
     owner = "bersace";
     repo = "periodiq";
diff --git a/pkgs/development/python-modules/phx-class-registry/default.nix b/pkgs/development/python-modules/phx-class-registry/default.nix
index 0997f7987ada..2395471ef707 100644
--- a/pkgs/development/python-modules/phx-class-registry/default.nix
+++ b/pkgs/development/python-modules/phx-class-registry/default.nix
@@ -2,13 +2,11 @@
 , buildPythonPackage
 , fetchFromGitHub
 , pytestCheckHook
-, pythonOlder
 }:
 
 buildPythonPackage rec {
   pname = "class-registry";
   version = "4.1.0";
-  disabled = pythonOlder "3.5";
 
   src = fetchFromGitHub {
     owner = "todofixthis";
diff --git a/pkgs/development/python-modules/pvextractor/default.nix b/pkgs/development/python-modules/pvextractor/default.nix
index 4d39db14d714..455d881f48ee 100644
--- a/pkgs/development/python-modules/pvextractor/default.nix
+++ b/pkgs/development/python-modules/pvextractor/default.nix
@@ -1,7 +1,6 @@
 { lib
 , buildPythonPackage
 , fetchFromGitHub
-, pythonOlder
 , astropy
 , qtpy
 , pyqt6
@@ -20,8 +19,6 @@ buildPythonPackage rec {
   version = "0.4";
   format = "setuptools";
 
-  disabled = pythonOlder "3.5";
-
   src = fetchFromGitHub {
     owner = "radio-astro-tools";
     repo = pname;
diff --git a/pkgs/development/python-modules/py-cid/default.nix b/pkgs/development/python-modules/py-cid/default.nix
index 947583f0a7b3..7cd131778cad 100644
--- a/pkgs/development/python-modules/py-cid/default.nix
+++ b/pkgs/development/python-modules/py-cid/default.nix
@@ -1,7 +1,6 @@
 { lib
 , buildPythonPackage
 , fetchFromGitHub
-, pythonOlder
 , pytestCheckHook
 , base58
 , py-multibase
@@ -15,7 +14,6 @@ buildPythonPackage rec {
   pname = "py-cid";
   version = "0.3.0";
   format = "setuptools";
-  disabled = pythonOlder "3.5";
 
   src = fetchFromGitHub {
     owner = "ipld";
diff --git a/pkgs/development/python-modules/py-multiaddr/default.nix b/pkgs/development/python-modules/py-multiaddr/default.nix
index 28ee3cffb917..6d0b6aa756eb 100644
--- a/pkgs/development/python-modules/py-multiaddr/default.nix
+++ b/pkgs/development/python-modules/py-multiaddr/default.nix
@@ -1,7 +1,6 @@
 { lib
 , buildPythonPackage
 , fetchFromGitHub
-, pythonOlder
 , varint
 , base58
 , netaddr
@@ -15,7 +14,6 @@ buildPythonPackage rec {
   pname = "py-multiaddr";
   version = "0.0.9";
   format = "setuptools";
-  disabled = pythonOlder "3.5";
 
   src = fetchFromGitHub {
     owner = "multiformats";
diff --git a/pkgs/development/python-modules/pycarwings2/default.nix b/pkgs/development/python-modules/pycarwings2/default.nix
index 0158e2c01856..c9471ea994be 100644
--- a/pkgs/development/python-modules/pycarwings2/default.nix
+++ b/pkgs/development/python-modules/pycarwings2/default.nix
@@ -2,7 +2,6 @@
 , buildPythonPackage
 , fetchFromGitHub
 , pytestCheckHook
-, pythonOlder
 , pyyaml
 , iso8601
 , requests
@@ -14,8 +13,6 @@ buildPythonPackage rec {
   version = "2.14";
   format = "setuptools";
 
-  disabled = pythonOlder "3.5";
-
   src = fetchFromGitHub {
     owner = "filcole";
     repo = pname;
diff --git a/pkgs/development/python-modules/pycm/default.nix b/pkgs/development/python-modules/pycm/default.nix
index 58570c177902..b4fbce6e4dfb 100644
--- a/pkgs/development/python-modules/pycm/default.nix
+++ b/pkgs/development/python-modules/pycm/default.nix
@@ -4,7 +4,6 @@
 , matplotlib
 , numpy
 , pytestCheckHook
-, pythonOlder
 , seaborn
 }:
 
@@ -13,8 +12,6 @@ buildPythonPackage rec {
   version = "4.0";
   format = "setuptools";
 
-  disabled = pythonOlder "3.5";
-
   src = fetchFromGitHub {
     owner = "sepandhaghighi";
     repo = pname;
diff --git a/pkgs/development/python-modules/pycurl/default.nix b/pkgs/development/python-modules/pycurl/default.nix
index 3e966057bb24..8a3d7cb6689b 100644
--- a/pkgs/development/python-modules/pycurl/default.nix
+++ b/pkgs/development/python-modules/pycurl/default.nix
@@ -3,7 +3,6 @@
 , buildPythonPackage
 , isPyPy
 , fetchPypi
-, pythonOlder
 , curl
 , openssl
 , bottle
@@ -15,7 +14,7 @@ buildPythonPackage rec {
   pname = "pycurl";
   version = "7.45.3";
   format = "setuptools";
-  disabled = isPyPy || (pythonOlder "3.5"); # https://github.com/pycurl/pycurl/issues/208
+  disabled = isPyPy; # https://github.com/pycurl/pycurl/issues/208
 
   src = fetchPypi {
     inherit pname version;
diff --git a/pkgs/development/python-modules/pydot/default.nix b/pkgs/development/python-modules/pydot/default.nix
index 94494842a9d0..d9de5c9e3472 100644
--- a/pkgs/development/python-modules/pydot/default.nix
+++ b/pkgs/development/python-modules/pydot/default.nix
@@ -3,10 +3,8 @@
 , fetchPypi
 , substituteAll
 , graphviz
-, python
 , pytestCheckHook
 , chardet
-, pythonOlder
 , pyparsing
 }:
 
@@ -15,8 +13,6 @@ buildPythonPackage rec {
   version = "2.0.0";
   format = "setuptools";
 
-  disabled = pythonOlder "3.5";
-
   src = fetchPypi {
     inherit pname version;
     sha256 = "sha256-YCRq8hUSP6Bi8hzXkb5n3aI6bygN8J9okZ5jeh5PMjU=";
diff --git a/pkgs/development/python-modules/pyfakefs/default.nix b/pkgs/development/python-modules/pyfakefs/default.nix
index 6e31c1e2e236..4007a8243e42 100644
--- a/pkgs/development/python-modules/pyfakefs/default.nix
+++ b/pkgs/development/python-modules/pyfakefs/default.nix
@@ -2,7 +2,6 @@
 , stdenv
 , buildPythonPackage
 , fetchPypi
-, pythonOlder
 
 # build-system
 , setuptools
@@ -18,8 +17,6 @@ buildPythonPackage rec {
   version = "5.4.1";
   pyproject = true;
 
-  disabled = pythonOlder "3.5";
-
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-IMtR6GDC8/+DhZFirVE0u4sKHnqB3woYz8zEhi0Nncw=";
diff --git a/pkgs/development/python-modules/pygatt/default.nix b/pkgs/development/python-modules/pygatt/default.nix
index 67a7fea6b334..8d6dfbef2d56 100644
--- a/pkgs/development/python-modules/pygatt/default.nix
+++ b/pkgs/development/python-modules/pygatt/default.nix
@@ -6,7 +6,6 @@
 , pexpect
 , pyserial
 , pytestCheckHook
-, pythonOlder
 , setuptools
 }:
 
@@ -15,8 +14,6 @@ buildPythonPackage rec {
   version = "4.0.5";
   pyproject = true;
 
-  disabled = pythonOlder "3.5";
-
   src = fetchFromGitHub {
     owner = "peplin";
     repo = "pygatt";
diff --git a/pkgs/development/python-modules/pymediaroom/default.nix b/pkgs/development/python-modules/pymediaroom/default.nix
index 744ef3d02e2b..c6ba7cb2a99a 100644
--- a/pkgs/development/python-modules/pymediaroom/default.nix
+++ b/pkgs/development/python-modules/pymediaroom/default.nix
@@ -2,7 +2,6 @@
 , async-timeout
 , buildPythonPackage
 , fetchPypi
-, pythonOlder
 , xmltodict
 }:
 
@@ -10,7 +9,6 @@ buildPythonPackage rec {
   pname = "pymediaroom";
   version = "0.6.5.4";
   format = "setuptools";
-  disabled = pythonOlder "3.5";
 
   src = fetchPypi {
     inherit pname version;
diff --git a/pkgs/development/python-modules/pymitv/default.nix b/pkgs/development/python-modules/pymitv/default.nix
index 98d3a88e97b9..496430d63491 100644
--- a/pkgs/development/python-modules/pymitv/default.nix
+++ b/pkgs/development/python-modules/pymitv/default.nix
@@ -1,7 +1,6 @@
 { lib
 , buildPythonPackage
 , fetchPypi
-, pythonOlder
 , requests
 }:
 
@@ -9,7 +8,6 @@ buildPythonPackage rec {
   pname = "pymitv";
   version = "1.5.0";
   format = "setuptools";
-  disabled = pythonOlder "3.5";
 
   src = fetchPypi {
     inherit pname version;
diff --git a/pkgs/development/python-modules/pypca/default.nix b/pkgs/development/python-modules/pypca/default.nix
index 7ca099f2d865..df0dd4107816 100644
--- a/pkgs/development/python-modules/pypca/default.nix
+++ b/pkgs/development/python-modules/pypca/default.nix
@@ -2,7 +2,6 @@
 , buildPythonPackage
 , colorlog
 , fetchPypi
-, pythonOlder
 , pyserial
 }:
 
@@ -10,7 +9,6 @@ buildPythonPackage rec {
   pname = "pypca";
   version = "0.0.13";
   format = "setuptools";
-  disabled = pythonOlder "3.5";
 
   src = fetchPypi {
     inherit pname version;
diff --git a/pkgs/development/python-modules/pyrender/default.nix b/pkgs/development/python-modules/pyrender/default.nix
index 41214174ae78..07dbdf77118c 100644
--- a/pkgs/development/python-modules/pyrender/default.nix
+++ b/pkgs/development/python-modules/pyrender/default.nix
@@ -1,6 +1,5 @@
 { lib
 , buildPythonPackage
-, pythonOlder
 , fetchFromGitHub
 , fetchpatch
 , setuptools
@@ -22,8 +21,6 @@ buildPythonPackage rec {
   version = "0.1.45";
   pyproject = true;
 
-  disabled = pythonOlder "3.5";
-
   src = fetchFromGitHub {
     owner = "mmatl";
     repo = "pyrender";
diff --git a/pkgs/development/python-modules/pysbd/default.nix b/pkgs/development/python-modules/pysbd/default.nix
index f2062569534e..b5b1e5512035 100644
--- a/pkgs/development/python-modules/pysbd/default.nix
+++ b/pkgs/development/python-modules/pysbd/default.nix
@@ -1,7 +1,6 @@
 { lib
 , buildPythonPackage
 , fetchFromGitHub
-, pythonOlder
 , tqdm
 , spacy
 }:
@@ -10,7 +9,6 @@ buildPythonPackage rec {
   pname = "pysbd";
   version = "0.3.4";
   format = "setuptools";
-  disabled = pythonOlder "3.5";
 
   # provides no sdist on pypi
   src = fetchFromGitHub {
diff --git a/pkgs/development/python-modules/pyserial-asyncio/default.nix b/pkgs/development/python-modules/pyserial-asyncio/default.nix
index 6167c40d44f0..dd3133524466 100644
--- a/pkgs/development/python-modules/pyserial-asyncio/default.nix
+++ b/pkgs/development/python-modules/pyserial-asyncio/default.nix
@@ -1,7 +1,6 @@
 { lib
 , buildPythonPackage
 , fetchPypi
-, pythonOlder
 , pyserial
 }:
 
@@ -10,8 +9,6 @@ buildPythonPackage rec {
   version = "0.6";
   format = "setuptools";
 
-  disabled = pythonOlder "3.5";
-
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-tgMpI+BenXXsF6WvmphCnEbSg5rfr4BgTVLg+qzXoy8=";
diff --git a/pkgs/development/python-modules/pytest-cid/default.nix b/pkgs/development/python-modules/pytest-cid/default.nix
index eea7a6ead0ee..1b159b9386b4 100644
--- a/pkgs/development/python-modules/pytest-cid/default.nix
+++ b/pkgs/development/python-modules/pytest-cid/default.nix
@@ -1,7 +1,6 @@
 { lib
 , fetchFromGitHub
 , buildPythonPackage
-, pythonOlder
 , flit-core
 , py-cid
 , pytestCheckHook
@@ -12,7 +11,6 @@ buildPythonPackage rec {
   pname = "pytest-cid";
   version = "1.1.2";
   format = "pyproject";
-  disabled = pythonOlder "3.5";
 
   src = fetchFromGitHub {
     owner = "ntninja";
diff --git a/pkgs/development/python-modules/pytest-click/default.nix b/pkgs/development/python-modules/pytest-click/default.nix
index eaf81fa468db..ec4570fe968b 100644
--- a/pkgs/development/python-modules/pytest-click/default.nix
+++ b/pkgs/development/python-modules/pytest-click/default.nix
@@ -1,7 +1,6 @@
 { lib
 , buildPythonPackage
 , fetchFromGitHub
-, pythonOlder
 , pytest
 , click
 , pytestCheckHook
@@ -11,7 +10,6 @@ buildPythonPackage rec {
   pname = "pytest-click";
   version = "1.1.0";
   format = "setuptools";
-  disabled = pythonOlder "3.5";
 
   src = fetchFromGitHub {
     owner = "Stranger6667";
diff --git a/pkgs/development/python-modules/pytest-flakes/default.nix b/pkgs/development/python-modules/pytest-flakes/default.nix
index d6709da423ad..c113db77f282 100644
--- a/pkgs/development/python-modules/pytest-flakes/default.nix
+++ b/pkgs/development/python-modules/pytest-flakes/default.nix
@@ -1,4 +1,4 @@
-{ lib, buildPythonPackage, fetchPypi, pythonOlder
+{ lib, buildPythonPackage, fetchPypi
 , pytest
 , pyflakes
 }:
@@ -9,7 +9,6 @@ buildPythonPackage rec {
   pname = "pytest-flakes";
   version = "4.0.5";
   format = "setuptools";
-  disabled = pythonOlder "3.5";
 
   src = fetchPypi {
     inherit pname version;
diff --git a/pkgs/development/python-modules/pytest-random-order/default.nix b/pkgs/development/python-modules/pytest-random-order/default.nix
index 2b2b6624c099..de926df6a49b 100644
--- a/pkgs/development/python-modules/pytest-random-order/default.nix
+++ b/pkgs/development/python-modules/pytest-random-order/default.nix
@@ -5,7 +5,6 @@
 , pytest
 , pytest-xdist
 , pytestCheckHook
-, pythonOlder
 , setuptools
 }:
 
@@ -14,8 +13,6 @@ buildPythonPackage rec {
   version = "1.1.1";
   pyproject = true;
 
-  disabled = pythonOlder "3.5";
-
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-RHLX008fHF86NZxP/FwT7QZSMvMeyhnIhEwatAbnkIA=";
diff --git a/pkgs/development/python-modules/pytest-resource-path/default.nix b/pkgs/development/python-modules/pytest-resource-path/default.nix
index 28e62eaa7e45..da7b5919e765 100644
--- a/pkgs/development/python-modules/pytest-resource-path/default.nix
+++ b/pkgs/development/python-modules/pytest-resource-path/default.nix
@@ -1,6 +1,5 @@
 { lib
 , buildPythonPackage
-, pythonOlder
 , fetchFromGitHub
 , colorama
 , pytest
@@ -11,7 +10,6 @@ buildPythonPackage rec {
   pname = "pytest-resource-path";
   version = "1.3.0";
   format = "setuptools";
-  disabled = pythonOlder "3.5";
 
   src = fetchFromGitHub {
     owner = "yukihiko-shinoda";
diff --git a/pkgs/development/python-modules/pytest-snapshot/default.nix b/pkgs/development/python-modules/pytest-snapshot/default.nix
index c04c9b74e3b3..02f560a7adbb 100644
--- a/pkgs/development/python-modules/pytest-snapshot/default.nix
+++ b/pkgs/development/python-modules/pytest-snapshot/default.nix
@@ -5,7 +5,6 @@
 , pytest
 , setuptools-scm
 , pytest7CheckHook
-, pythonOlder
 }:
 
 buildPythonPackage rec {
@@ -13,8 +12,6 @@ buildPythonPackage rec {
   version = "0.9.0";
   format = "setuptools";
 
-  disabled = pythonOlder "3.5";
-
   src = fetchFromGitHub {
     owner = "joseph-roitman";
     repo = pname;
diff --git a/pkgs/development/python-modules/python-gammu/default.nix b/pkgs/development/python-modules/python-gammu/default.nix
index 4fb5e259329a..4b75ced4b610 100644
--- a/pkgs/development/python-modules/python-gammu/default.nix
+++ b/pkgs/development/python-modules/python-gammu/default.nix
@@ -2,7 +2,6 @@
 , buildPythonPackage
 , fetchFromGitHub
   #, pytestCheckHook
-, pythonOlder
 , pkg-config
 , gammu
 }:
@@ -12,8 +11,6 @@ buildPythonPackage rec {
   version = "3.2.4";
   format = "setuptools";
 
-  disabled = pythonOlder "3.5";
-
   src = fetchFromGitHub {
     owner = "gammu";
     repo = pname;
diff --git a/pkgs/development/python-modules/python-tado/default.nix b/pkgs/development/python-modules/python-tado/default.nix
index 6fb45f4f7282..678b4ba7c9f0 100644
--- a/pkgs/development/python-modules/python-tado/default.nix
+++ b/pkgs/development/python-modules/python-tado/default.nix
@@ -3,7 +3,6 @@
   buildPythonPackage,
   fetchFromGitHub,
   pytestCheckHook,
-  pythonOlder,
   requests,
   setuptools,
 }:
@@ -13,8 +12,6 @@ buildPythonPackage rec {
   version = "0.17.6";
   pyproject = true;
 
-  disabled = pythonOlder "3.5";
-
   src = fetchFromGitHub {
     owner = "wmalgadey";
     repo = "PyTado";
diff --git a/pkgs/development/python-modules/pytikz-allefeld/default.nix b/pkgs/development/python-modules/pytikz-allefeld/default.nix
index 9dd0bdb2bbe6..46f6294a724d 100644
--- a/pkgs/development/python-modules/pytikz-allefeld/default.nix
+++ b/pkgs/development/python-modules/pytikz-allefeld/default.nix
@@ -2,7 +2,6 @@
 , stdenv
 , fetchFromGitHub
 , buildPythonPackage
-, pythonOlder
 , setuptools
 , pymupdf
 , numpy
@@ -15,8 +14,6 @@ buildPythonPackage rec {
   version = "unstable-2022-11-01";
   pyproject = true;
 
-  disabled = pythonOlder "3.5";
-
   src = fetchFromGitHub {
     owner = "allefeld";
     repo = "pytikz";
diff --git a/pkgs/development/python-modules/pywebview/default.nix b/pkgs/development/python-modules/pywebview/default.nix
index b2d832275221..df637aa3bd19 100644
--- a/pkgs/development/python-modules/pywebview/default.nix
+++ b/pkgs/development/python-modules/pywebview/default.nix
@@ -20,8 +20,6 @@ buildPythonPackage rec {
   version = "5.0.5";
   pyproject = true;
 
-  disabled = pythonOlder "3.5";
-
   src = fetchFromGitHub {
     owner = "r0x0r";
     repo = "pywebview";
diff --git a/pkgs/development/python-modules/qudida/default.nix b/pkgs/development/python-modules/qudida/default.nix
index 48d83c4d14ee..79cc9f8391d5 100644
--- a/pkgs/development/python-modules/qudida/default.nix
+++ b/pkgs/development/python-modules/qudida/default.nix
@@ -3,7 +3,6 @@
 , fetchPypi
 , numpy
 , opencv4
-, pythonOlder
 , pythonRelaxDepsHook
 , scikit-learn
 , typing-extensions
@@ -14,8 +13,6 @@ buildPythonPackage rec {
   version = "0.0.4";
   format = "setuptools";
 
-  disabled = pythonOlder "3.5";
-
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-2xmOKIerDJqgAj5WWvv/Qd+3azYfhf1eE/eA11uhjMg=";
diff --git a/pkgs/development/python-modules/relatorio/default.nix b/pkgs/development/python-modules/relatorio/default.nix
index 23a3a87df727..bf4f105f13ce 100644
--- a/pkgs/development/python-modules/relatorio/default.nix
+++ b/pkgs/development/python-modules/relatorio/default.nix
@@ -1,6 +1,5 @@
 { lib
 , buildPythonPackage
-, pythonOlder
 , fetchPypi
 , genshi
 , lxml
@@ -13,8 +12,6 @@ buildPythonPackage rec {
   pname = "relatorio";
   version = "0.10.2";
 
-  disabled = pythonOlder "3.5";
-
   format = "setuptools";
 
   src = fetchPypi {
diff --git a/pkgs/development/python-modules/repeated-test/default.nix b/pkgs/development/python-modules/repeated-test/default.nix
index f87d5cdc782c..a2d7764018a0 100644
--- a/pkgs/development/python-modules/repeated-test/default.nix
+++ b/pkgs/development/python-modules/repeated-test/default.nix
@@ -1,7 +1,6 @@
 { lib
 , buildPythonPackage
 , fetchPypi
-, pythonOlder
 , setuptools-scm
 , pytestCheckHook
 }:
@@ -11,8 +10,6 @@ buildPythonPackage rec {
   version = "2.3.3";
   format = "pyproject";
 
-  disabled = pythonOlder "3.5";
-
   src = fetchPypi {
     pname = "repeated_test";
     inherit version;
diff --git a/pkgs/development/python-modules/rzpipe/default.nix b/pkgs/development/python-modules/rzpipe/default.nix
index d5a98e0c63bb..e305730ddff1 100644
--- a/pkgs/development/python-modules/rzpipe/default.nix
+++ b/pkgs/development/python-modules/rzpipe/default.nix
@@ -1,7 +1,6 @@
 { lib
 , buildPythonPackage
 , fetchPypi
-, pythonOlder
 }:
 
 buildPythonPackage rec {
@@ -9,8 +8,6 @@ buildPythonPackage rec {
   version = "0.6.0";
   format = "setuptools";
 
-  disabled = pythonOlder "3.5";
-
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-py4oiNp+WUcOGHn2AdHyIpgV8BsI8A1gtJi2joi1Wxc=";
diff --git a/pkgs/development/python-modules/sdkmanager/default.nix b/pkgs/development/python-modules/sdkmanager/default.nix
index ebace96d136b..e337028c9840 100644
--- a/pkgs/development/python-modules/sdkmanager/default.nix
+++ b/pkgs/development/python-modules/sdkmanager/default.nix
@@ -1,7 +1,6 @@
 { lib
 , buildPythonPackage
 , fetchFromGitLab
-, pythonOlder
 , pythonAtLeast
 , argcomplete
 , requests
@@ -14,8 +13,6 @@ buildPythonPackage rec {
   version = "0.6.7";
   format = "setuptools";
 
-  disabled = pythonOlder "3.5";
-
   src = fetchFromGitLab {
     owner = "fdroid";
     repo = pname;
diff --git a/pkgs/development/python-modules/seekpath/default.nix b/pkgs/development/python-modules/seekpath/default.nix
index 39b173d0875f..273f62aaebec 100644
--- a/pkgs/development/python-modules/seekpath/default.nix
+++ b/pkgs/development/python-modules/seekpath/default.nix
@@ -1,10 +1,9 @@
-{ lib, buildPythonPackage, fetchFromGitHub, pythonOlder, numpy, future, spglib, glibcLocales, pytest, scipy }:
+{ lib, buildPythonPackage, fetchFromGitHub, numpy, future, spglib, glibcLocales, pytest, scipy }:
 
 buildPythonPackage rec {
   pname = "seekpath";
   version = "2.0.1";
   format = "setuptools";
-  disabled = pythonOlder "3.5";
 
   src = fetchFromGitHub {
     owner = "giovannipizzi";
diff --git a/pkgs/development/python-modules/sentence-splitter/default.nix b/pkgs/development/python-modules/sentence-splitter/default.nix
index 38ebc7fd6e2e..ba0a77ab686b 100644
--- a/pkgs/development/python-modules/sentence-splitter/default.nix
+++ b/pkgs/development/python-modules/sentence-splitter/default.nix
@@ -1,6 +1,5 @@
 { lib
 , buildPythonPackage
-, pythonOlder
 , fetchFromGitHub
 
 , pytestCheckHook
@@ -12,8 +11,6 @@ buildPythonPackage rec {
   version = "1.4";
   format = "setuptools";
 
-  disabled = pythonOlder "3.5";
-
   src = fetchFromGitHub {
     owner = "mediacloud";
     repo = "sentence-splitter";
diff --git a/pkgs/development/python-modules/sentinels/default.nix b/pkgs/development/python-modules/sentinels/default.nix
index 331c957a9f4f..7db7a5bb402c 100644
--- a/pkgs/development/python-modules/sentinels/default.nix
+++ b/pkgs/development/python-modules/sentinels/default.nix
@@ -1,6 +1,5 @@
 { lib
 , buildPythonPackage
-, pythonOlder
 , fetchPypi
 , setuptools
 , pytestCheckHook
@@ -11,8 +10,6 @@ buildPythonPackage rec {
   version = "1.0.0";
   format = "setuptools";
 
-  disabled = pythonOlder "3.5";
-
   src = fetchPypi {
     inherit pname version;
     sha256 = "1cglkxph47pki4db4kjx5g4ikxp2milqdlcjgqwmx4p1gx6p1q3v";
diff --git a/pkgs/development/python-modules/somfy-mylink-synergy/default.nix b/pkgs/development/python-modules/somfy-mylink-synergy/default.nix
index fce4af208680..d5fd24f8fbe3 100644
--- a/pkgs/development/python-modules/somfy-mylink-synergy/default.nix
+++ b/pkgs/development/python-modules/somfy-mylink-synergy/default.nix
@@ -1,6 +1,5 @@
 { lib
 , buildPythonPackage
-, pythonOlder
 , fetchFromGitHub
 }:
 
@@ -9,8 +8,6 @@ buildPythonPackage rec {
   version = "1.0.6";
   format = "setuptools";
 
-  disabled = pythonOlder "3.5";
-
   src = fetchFromGitHub {
     owner = "bendews";
     repo = "somfy-mylink-synergy";
diff --git a/pkgs/development/python-modules/starline/default.nix b/pkgs/development/python-modules/starline/default.nix
index 0496aad83261..b04fe1dad4e7 100644
--- a/pkgs/development/python-modules/starline/default.nix
+++ b/pkgs/development/python-modules/starline/default.nix
@@ -1,6 +1,5 @@
 { lib
 , buildPythonPackage
-, pythonOlder
 , fetchPypi
 , fetchpatch
 , setuptools
@@ -11,8 +10,6 @@ buildPythonPackage rec {
   pname = "starline";
   version = "0.1.5";
 
-  disabled = pythonOlder "3.5";
-
   pyproject = true;
 
   src = fetchPypi {
diff --git a/pkgs/development/python-modules/synergy/default.nix b/pkgs/development/python-modules/synergy/default.nix
index 570390d67f15..0ccf527fcd94 100644
--- a/pkgs/development/python-modules/synergy/default.nix
+++ b/pkgs/development/python-modules/synergy/default.nix
@@ -2,7 +2,6 @@
 , buildPythonPackage
 , fetchFromGitHub
 , pytestCheckHook
-, pythonOlder
 , numpy
 , scipy
 , matplotlib
@@ -14,7 +13,6 @@ buildPythonPackage rec {
   pname = "synergy";
   version = "0.5.1";
   format = "setuptools";
-  disabled = pythonOlder "3.5";
 
   # Pypi does not contain unit tests
   src = fetchFromGitHub {
diff --git a/pkgs/development/python-modules/telethon/default.nix b/pkgs/development/python-modules/telethon/default.nix
index f40809dabf9e..5cff769f17af 100644
--- a/pkgs/development/python-modules/telethon/default.nix
+++ b/pkgs/development/python-modules/telethon/default.nix
@@ -4,7 +4,6 @@
 , openssl
 , rsa
 , pyaes
-, pythonOlder
 , setuptools
 , pytest-asyncio
 , pytestCheckHook
@@ -14,7 +13,6 @@ buildPythonPackage rec {
   pname = "telethon";
   version = "1.26.1";
   format = "pyproject";
-  disabled = pythonOlder "3.5";
 
   src = fetchFromGitHub {
     owner = "LonamiWebs";
diff --git a/pkgs/development/python-modules/tinydb/default.nix b/pkgs/development/python-modules/tinydb/default.nix
index 2786018b99ad..f2e5ad754cd3 100644
--- a/pkgs/development/python-modules/tinydb/default.nix
+++ b/pkgs/development/python-modules/tinydb/default.nix
@@ -1,6 +1,5 @@
 { lib
 , buildPythonPackage
-, pythonOlder
 , fetchFromGitHub
 , poetry-core
 , pytestCheckHook
@@ -11,7 +10,6 @@
 buildPythonPackage rec {
   pname = "tinydb";
   version = "4.8.0";
-  disabled = pythonOlder "3.5";
   format = "pyproject";
 
   src = fetchFromGitHub {
diff --git a/pkgs/development/python-modules/ufonormalizer/default.nix b/pkgs/development/python-modules/ufonormalizer/default.nix
index bfc354c116e0..12c46943895d 100644
--- a/pkgs/development/python-modules/ufonormalizer/default.nix
+++ b/pkgs/development/python-modules/ufonormalizer/default.nix
@@ -1,12 +1,10 @@
-{ lib, buildPythonPackage, fetchPypi, pythonOlder, setuptools-scm }:
+{ lib, buildPythonPackage, fetchPypi, setuptools-scm }:
 
 buildPythonPackage rec {
   pname = "ufonormalizer";
   version = "0.6.1";
   format = "setuptools";
 
-  disabled = pythonOlder "3.5";
-
   src = fetchPypi {
     inherit pname version;
     sha256 = "e61110e75a500083f265385b1354b578610f9542e3bbbeedb98a2a6155e4aa6c";
diff --git a/pkgs/development/python-modules/uharfbuzz/default.nix b/pkgs/development/python-modules/uharfbuzz/default.nix
index b4ea16f1abd5..fcfa625d2e6b 100644
--- a/pkgs/development/python-modules/uharfbuzz/default.nix
+++ b/pkgs/development/python-modules/uharfbuzz/default.nix
@@ -2,7 +2,6 @@
 , stdenv
 , buildPythonPackage
 , fetchFromGitHub
-, pythonOlder
 , cython
 , setuptools
 , setuptools-scm
@@ -15,8 +14,6 @@ buildPythonPackage rec {
   version = "0.39.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.5";
-
   src = fetchFromGitHub {
     owner = "harfbuzz";
     repo = "uharfbuzz";
diff --git a/pkgs/development/python-modules/unidecode/default.nix b/pkgs/development/python-modules/unidecode/default.nix
index 23263403fbd2..b79eda544847 100644
--- a/pkgs/development/python-modules/unidecode/default.nix
+++ b/pkgs/development/python-modules/unidecode/default.nix
@@ -2,7 +2,6 @@
 , buildPythonPackage
 , fetchFromGitHub
 , pytestCheckHook
-, pythonOlder
 , setuptools
 }:
 
@@ -11,8 +10,6 @@ buildPythonPackage rec {
   version = "1.3.8";
   pyproject = true;
 
-  disabled = pythonOlder "3.5";
-
   src = fetchFromGitHub {
     owner = "avian2";
     repo = "unidecode";
diff --git a/pkgs/development/python-modules/wrapio/default.nix b/pkgs/development/python-modules/wrapio/default.nix
index 9227009647d1..fee78c0b69b8 100644
--- a/pkgs/development/python-modules/wrapio/default.nix
+++ b/pkgs/development/python-modules/wrapio/default.nix
@@ -1,6 +1,5 @@
 { lib
 , buildPythonPackage
-, pythonOlder
 , fetchPypi
 }:
 
@@ -9,8 +8,6 @@ buildPythonPackage rec {
   version = "2.0.0";
   format = "setuptools";
 
-  disabled = pythonOlder "3.5";
-
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-CUocIbdZ/tJQCxAHzhFpB267ynlXf8Mu+thcRRc0yeg=";
diff --git a/pkgs/development/python-modules/xpath-expressions/default.nix b/pkgs/development/python-modules/xpath-expressions/default.nix
index 97e5e62b01aa..5f353059f9a5 100644
--- a/pkgs/development/python-modules/xpath-expressions/default.nix
+++ b/pkgs/development/python-modules/xpath-expressions/default.nix
@@ -4,7 +4,6 @@
 , fetchpatch
 , lxml
 , poetry-core
-, pythonOlder
 , pytestCheckHook
 }:
 
@@ -12,7 +11,6 @@ buildPythonPackage rec {
   pname = "xpath-expressions";
   version = "1.1.0";
   format = "pyproject";
-  disabled = pythonOlder "3.5";
 
   src = fetchFromGitHub {
     owner = "orf";
diff --git a/pkgs/development/python-modules/yanc/default.nix b/pkgs/development/python-modules/yanc/default.nix
index 44ecf960c95e..ff75b5789edf 100644
--- a/pkgs/development/python-modules/yanc/default.nix
+++ b/pkgs/development/python-modules/yanc/default.nix
@@ -1,4 +1,4 @@
-{ lib, buildPythonPackage, pythonOlder, fetchPypi, nose }:
+{ lib, buildPythonPackage, fetchPypi, nose }:
 
 buildPythonPackage rec {
   pname = "yanc";
@@ -11,7 +11,7 @@ buildPythonPackage rec {
   };
 
   # Tests fail on Python>=3.5. See: https://github.com/0compute/yanc/issues/10
-  doCheck = pythonOlder "3.5";
+  doCheck = false;
 
   nativeCheckInputs = [ nose ];
 
diff --git a/pkgs/development/tools/bashate/default.nix b/pkgs/development/tools/bashate/default.nix
index 69538a923d14..c6d8782ec77c 100644
--- a/pkgs/development/tools/bashate/default.nix
+++ b/pkgs/development/tools/bashate/default.nix
@@ -6,7 +6,6 @@
 , mock
 , pbr
 , pytestCheckHook
-, pythonOlder
 , setuptools
 , testtools
 }:
@@ -14,7 +13,6 @@
 buildPythonApplication rec {
   pname = "bashate";
   version = "2.1.1";
-  disabled = pythonOlder "3.5";
 
   src = fetchPypi {
     inherit pname version;
