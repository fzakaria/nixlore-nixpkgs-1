From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages: remove unused arguments
Date: Sat, 27 Jul 2024 03:24:06 +0000
Message-ID: <330312.patch.204e7776920d@nixpkgs.nixlore.dev>
In-Reply-To: <330312@nixpkgs.nixlore.dev>
References: <330312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330312/commits/204e7776920d95f2203ff8e2ad3d544b2ef0c5d4
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/adb-shell/default.nix    | 1 -
 pkgs/development/python-modules/aiobiketrax/default.nix  | 1 -
 .../python-modules/aiolifx-themes/default.nix            | 1 -
 pkgs/development/python-modules/aiorwlock/default.nix    | 1 -
 .../python-modules/albumentations/default.nix            | 2 --
 .../python-modules/ansible-navigator/default.nix         | 1 -
 pkgs/development/python-modules/apispec/default.nix      | 1 -
 pkgs/development/python-modules/asdf-astropy/default.nix | 2 --
 pkgs/development/python-modules/atom/default.nix         | 1 -
 pkgs/development/python-modules/awswrangler/default.nix  | 1 -
 .../azure-mgmt-containerinstance/default.nix             | 1 -
 .../azure-mgmt-containerservice/default.nix              | 1 -
 .../azure-mgmt-deploymentmanager/default.nix             | 1 -
 .../python-modules/azure-search-documents/default.nix    | 1 -
 .../python-modules/azure-storage-file-share/default.nix  | 1 -
 pkgs/development/python-modules/base2048/default.nix     | 1 -
 pkgs/development/python-modules/basemap-data/default.nix | 9 ---------
 pkgs/development/python-modules/basemap/default.nix      | 1 -
 pkgs/development/python-modules/baycomp/default.nix      | 1 -
 pkgs/development/python-modules/bcrypt/3.nix             | 1 -
 pkgs/development/python-modules/bencode-py/default.nix   | 1 -
 pkgs/development/python-modules/bencoder/default.nix     | 1 -
 pkgs/development/python-modules/boto/default.nix         | 1 -
 pkgs/development/python-modules/bpycv/default.nix        | 3 ---
 pkgs/development/python-modules/bpython/default.nix      | 1 -
 pkgs/development/python-modules/brelpy/default.nix       | 1 -
 pkgs/development/python-modules/brother-ql/default.nix   | 2 --
 pkgs/development/python-modules/bundlewrap/default.nix   | 1 -
 pkgs/development/python-modules/cairocffi/default.nix    | 2 --
 .../development/python-modules/canonicaljson/default.nix | 1 -
 pkgs/development/python-modules/catalogue/default.nix    | 1 -
 pkgs/development/python-modules/certbot/default.nix      | 5 -----
 pkgs/development/python-modules/cfn-lint/default.nix     | 1 -
 pkgs/development/python-modules/checkdmarc/default.nix   | 1 -
 pkgs/development/python-modules/clarifai/default.nix     | 4 ----
 pkgs/development/python-modules/cli-helpers/default.nix  | 2 --
 pkgs/development/python-modules/contextlib2/default.nix  | 1 -
 pkgs/development/python-modules/cot/default.nix          | 1 -
 pkgs/development/python-modules/cppe/default.nix         | 1 -
 .../python-modules/craft-application/default.nix         | 1 -
 .../development/python-modules/craft-grammar/default.nix | 2 --
 pkgs/development/python-modules/craft-parts/default.nix  | 1 -
 pkgs/development/python-modules/cvxopt/default.nix       | 1 -
 pkgs/development/python-modules/datadog/default.nix      | 1 -
 .../python-modules/datasette-template-sql/default.nix    | 1 -
 pkgs/development/python-modules/datatable/default.nix    | 1 -
 pkgs/development/python-modules/dbt-bigquery/default.nix | 1 -
 .../python-modules/dbt-semantic-interfaces/default.nix   | 1 -
 .../python-modules/django-appconf/default.nix            | 1 -
 .../django-graphiql-debug-toolbar/default.nix            | 1 -
 .../python-modules/django-oauth-toolkit/default.nix      | 1 -
 .../development/python-modules/django-parler/default.nix | 2 --
 .../python-modules/django-picklefield/default.nix        | 2 --
 .../python-modules/django-scheduler/default.nix          | 2 --
 pkgs/development/python-modules/dukpy/default.nix        | 1 -
 pkgs/development/python-modules/e3-core/default.nix      | 8 --------
 .../python-modules/elasticsearch8/default.nix            | 1 -
 pkgs/development/python-modules/emailthreads/default.nix | 1 -
 pkgs/development/python-modules/entrypoints/default.nix  | 1 -
 pkgs/development/python-modules/envisage/default.nix     | 2 --
 .../python-modules/essentials-openapi/default.nix        | 1 -
 pkgs/development/python-modules/essentials/default.nix   | 1 -
 pkgs/development/python-modules/ete3/default.nix         | 1 -
 pkgs/development/python-modules/eventlet/default.nix     | 1 -
 .../python-modules/extension-helpers/default.nix         | 2 --
 pkgs/development/python-modules/eyed3/default.nix        | 1 -
 pkgs/development/python-modules/fakeredis/default.nix    | 1 -
 .../python-modules/farama-notifications/default.nix      | 1 -
 pkgs/development/python-modules/fastai/default.nix       | 1 -
 .../development/python-modules/fiblary3-fork/default.nix | 2 --
 pkgs/development/python-modules/formulaic/default.nix    | 1 -
 pkgs/development/python-modules/freertos-gdb/default.nix | 2 +-
 pkgs/development/python-modules/frozendict/default.nix   | 1 -
 .../development/python-modules/funcparserlib/default.nix | 1 -
 pkgs/development/python-modules/fx2/default.nix          | 1 -
 .../python-modules/gcs-oauth2-boto-plugin/default.nix    | 1 -
 pkgs/development/python-modules/gensim/default.nix       | 1 -
 pkgs/development/python-modules/gerbonara/default.nix    | 1 -
 .../python-modules/gevent-socketio/default.nix           | 1 -
 .../python-modules/geventhttpclient/default.nix          | 2 --
 .../python-modules/git-annex-adapter/default.nix         | 1 -
 pkgs/development/python-modules/gitpython/default.nix    | 1 -
 pkgs/development/python-modules/gradio/client.nix        | 1 -
 pkgs/development/python-modules/green/default.nix        | 1 -
 pkgs/development/python-modules/gwcs/default.nix         | 1 -
 pkgs/development/python-modules/hahomematic/default.nix  | 2 --
 .../python-modules/hatch-regex-commit/default.nix        | 1 -
 pkgs/development/python-modules/highdicom/default.nix    | 1 -
 pkgs/development/python-modules/hsh/default.nix          | 1 -
 pkgs/development/python-modules/httpie/default.nix       | 2 --
 pkgs/development/python-modules/httplib2/default.nix     | 1 -
 pkgs/development/python-modules/httpretty/default.nix    | 1 -
 pkgs/development/python-modules/httpx-socks/default.nix  | 2 --
 pkgs/development/python-modules/hyperion-py/default.nix  | 1 -
 pkgs/development/python-modules/image-diff/default.nix   | 1 -
 .../python-modules/imbalanced-learn/default.nix          | 1 -
 .../python-modules/import-expression/default.nix         | 1 -
 pkgs/development/python-modules/iniconfig/default.nix    | 1 -
 pkgs/development/python-modules/json2html/default.nix    | 1 -
 pkgs/development/python-modules/jsonargparse/default.nix | 3 ---
 pkgs/development/python-modules/kbcstorage/default.nix   | 1 -
 pkgs/development/python-modules/kurbopy/default.nix      | 2 --
 .../python-modules/langchain-mongodb/default.nix         | 1 -
 .../python-modules/langchain-openai/default.nix          | 2 --
 pkgs/development/python-modules/ldaptor/default.nix      | 2 --
 pkgs/development/python-modules/maestral/default.nix     | 1 -
 pkgs/development/python-modules/mat2/default.nix         | 1 -
 pkgs/development/python-modules/mccabe/default.nix       | 3 ---
 .../python-modules/mdformat-footnote/default.nix         | 2 --
 .../python-modules/mdformat-frontmatter/default.nix      | 2 --
 .../python-modules/mdformat-simple-breaks/default.nix    | 1 -
 .../python-modules/mdformat-tables/default.nix           | 1 -
 pkgs/development/python-modules/mdformat-toc/default.nix | 1 -
 pkgs/development/python-modules/mdformat/default.nix     | 3 ---
 pkgs/development/python-modules/meson-python/default.nix | 1 -
 pkgs/development/python-modules/metawear/default.nix     | 1 -
 .../python-modules/mkdocs-exclude/default.nix            | 1 -
 .../default.nix                                          | 1 -
 .../development/python-modules/mkdocs-macros/default.nix | 4 ----
 .../python-modules/mkdocs-macros/mkdocs-macros-test.nix  | 3 ---
 .../python-modules/mkdocs-redirects/default.nix          | 1 -
 .../python-modules/mkdocs-swagger-ui-tag/default.nix     | 1 -
 pkgs/development/python-modules/mlx/default.nix          | 1 -
 pkgs/development/python-modules/molbar/default.nix       | 1 -
 pkgs/development/python-modules/monai/default.nix        | 1 -
 .../python-modules/mysql-connector/default.nix           | 1 -
 pkgs/development/python-modules/napalm/default.nix       | 1 -
 .../python-modules/napari-console/default.nix            | 2 --
 .../python-modules/neoteroi-mkdocs/default.nix           | 1 -
 pkgs/development/python-modules/nianet/default.nix       | 1 -
 pkgs/development/python-modules/nibe/default.nix         | 1 -
 pkgs/development/python-modules/nipype/default.nix       | 1 -
 pkgs/development/python-modules/nmapthon2/default.nix    | 1 -
 pkgs/development/python-modules/numba/default.nix        | 1 -
 pkgs/development/python-modules/ocrmypdf/default.nix     | 2 --
 pkgs/development/python-modules/oletools/default.nix     | 1 -
 .../python-modules/online-judge-api-client/default.nix   | 1 -
 .../python-modules/opencensus-context/default.nix        | 1 -
 pkgs/development/python-modules/opencensus/default.nix   | 1 -
 .../python-modules/opentimestamps/default.nix            | 1 -
 pkgs/development/python-modules/packbits/default.nix     | 5 -----
 pkgs/development/python-modules/palace/default.nix       | 1 -
 pkgs/development/python-modules/papis/default.nix        | 1 -
 pkgs/development/python-modules/particle/default.nix     | 1 -
 pkgs/development/python-modules/paste/default.nix        | 1 -
 pkgs/development/python-modules/pathspec/default.nix     | 1 -
 .../python-modules/pc-ble-driver-py/default.nix          | 1 -
 pkgs/development/python-modules/pcapy-ng/default.nix     | 1 -
 pkgs/development/python-modules/pdm-pep517/default.nix   | 1 -
 pkgs/development/python-modules/pgsanity/default.nix     | 1 -
 pkgs/development/python-modules/photutils/default.nix    | 3 ---
 pkgs/development/python-modules/pluggy/default.nix       | 1 -
 pkgs/development/python-modules/plugp100/default.nix     | 1 -
 .../python-modules/polarizationsolver/default.nix        | 1 -
 pkgs/development/python-modules/preshed/default.nix      | 1 -
 .../python-modules/protonvpn-nm-lib/default.nix          | 1 -
 .../python-modules/pushover-complete/default.nix         | 1 -
 pkgs/development/python-modules/pychm/default.nix        | 1 -
 pkgs/development/python-modules/pycyphal/default.nix     | 1 -
 pkgs/development/python-modules/pydantic/default.nix     | 1 -
 pkgs/development/python-modules/pydigiham/default.nix    | 1 -
 pkgs/development/python-modules/pydot/default.nix        | 1 -
 .../python-modules/pygobject-stubs/default.nix           | 1 -
 pkgs/development/python-modules/pylibjpeg/default.nix    | 1 -
 pkgs/development/python-modules/pyliblo/default.nix      | 1 -
 pkgs/development/python-modules/pylnk3/default.nix       | 1 -
 pkgs/development/python-modules/pymatgen/default.nix     | 1 -
 pkgs/development/python-modules/pymoo/default.nix        | 1 -
 pkgs/development/python-modules/pyogg/default.nix        | 1 -
 pkgs/development/python-modules/pyotgw/default.nix       | 1 -
 pkgs/development/python-modules/pyparted/default.nix     | 1 -
 pkgs/development/python-modules/pypemicro/default.nix    | 1 -
 .../development/python-modules/pyproject-api/default.nix | 1 -
 .../python-modules/pyproject-metadata/default.nix        | 2 --
 pkgs/development/python-modules/pyqt/5.x.nix             | 1 -
 .../development/python-modules/pyqtwebengine/default.nix | 1 -
 pkgs/development/python-modules/pyqwikswitch/default.nix | 1 -
 pkgs/development/python-modules/pyrr/default.nix         | 1 -
 pkgs/development/python-modules/pyside2/default.nix      | 2 --
 .../python-modules/pysigma-backend-qradar/default.nix    | 1 -
 pkgs/development/python-modules/pysim/default.nix        | 1 -
 pkgs/development/python-modules/pyspf/default.nix        | 1 -
 pkgs/development/python-modules/pysvn/default.nix        | 2 --
 .../python-modules/pytest-regressions/default.nix        | 1 -
 .../python-modules/pytest-services/default.nix           | 1 -
 .../development/python-modules/pytest-socket/default.nix | 1 -
 .../python-modules/pytest-testmon/default.nix            | 1 -
 pkgs/development/python-modules/python-apt/default.nix   | 1 -
 pkgs/development/python-modules/python-box/default.nix   | 1 -
 .../python-modules/python-crfsuite/default.nix           | 1 -
 .../python-modules/python-djvulibre/default.nix          | 1 -
 .../python-modules/python-lsp-server/default.nix         | 1 -
 pkgs/development/python-modules/python-xapp/default.nix  | 1 -
 .../python-modules/python-xmp-toolkit/default.nix        | 1 -
 pkgs/development/python-modules/pytlv/default.nix        | 1 -
 .../python-modules/pyunifiprotect/default.nix            | 1 -
 pkgs/development/python-modules/quantulum3/default.nix   | 1 -
 .../python-modules/quantum-gateway/default.nix           | 1 -
 .../python-modules/querystring-parser/default.nix        | 1 -
 .../python-modules/readme-renderer/default.nix           | 1 -
 pkgs/development/python-modules/remotezip/default.nix    | 1 -
 pkgs/development/python-modules/reptor/default.nix       | 2 --
 .../python-modules/requests-aws4auth/default.nix         | 1 -
 .../development/python-modules/requests-hawk/default.nix | 1 -
 pkgs/development/python-modules/rich-click/default.nix   | 1 -
 pkgs/development/python-modules/riscof/default.nix       | 1 -
 pkgs/development/python-modules/rouge-score/default.nix  | 1 -
 pkgs/development/python-modules/ruff-api/default.nix     | 2 --
 .../python-modules/sensor-state-data/default.nix         | 2 --
 pkgs/development/python-modules/sip/default.nix          | 2 --
 pkgs/development/python-modules/sjcl/default.nix         | 1 -
 pkgs/development/python-modules/skorch/default.nix       | 1 -
 pkgs/development/python-modules/slack-bolt/default.nix   | 1 -
 pkgs/development/python-modules/smpp-pdu/default.nix     | 4 ----
 .../snakemake-interface-storage-plugins/default.nix      | 1 -
 pkgs/development/python-modules/socksio/default.nix      | 1 -
 pkgs/development/python-modules/soupsieve/default.nix    | 1 -
 .../development/python-modules/spacy-loggers/default.nix | 1 -
 pkgs/development/python-modules/spacy/default.nix        | 1 -
 pkgs/development/python-modules/speg/default.nix         | 1 -
 .../python-modules/sphinxcontrib-ditaa/default.nix       | 1 -
 .../sphinxcontrib-programoutput/default.nix              | 1 -
 .../python-modules/sphinxcontrib-wavedrom/default.nix    | 1 -
 pkgs/development/python-modules/spotipy/default.nix      | 1 -
 .../python-modules/sqlalchemy-jsonfield/default.nix      | 1 -
 pkgs/development/python-modules/sqltrie/default.nix      | 1 -
 pkgs/development/python-modules/succulent/default.nix    | 1 -
 .../development/python-modules/supervise-api/default.nix | 1 -
 pkgs/development/python-modules/tensorflow/bin.nix       | 1 -
 .../python-modules/tesla-wall-connector/default.nix      | 1 -
 pkgs/development/python-modules/timing-asgi/default.nix  | 1 -
 pkgs/development/python-modules/tomli-w/default.nix      | 1 -
 pkgs/development/python-modules/tomli/default.nix        | 1 -
 pkgs/development/python-modules/torch/bin.nix            | 1 -
 pkgs/development/python-modules/torch/default.nix        | 1 -
 pkgs/development/python-modules/tox/default.nix          | 1 -
 pkgs/development/python-modules/tpm2-pytss/default.nix   | 3 ---
 pkgs/development/python-modules/transitions/default.nix  | 1 -
 pkgs/development/python-modules/txtorcon/default.nix     | 4 ----
 pkgs/development/python-modules/umap-learn/default.nix   | 1 -
 pkgs/development/python-modules/umodbus/default.nix      | 1 -
 .../python-modules/validator-collection/default.nix      | 1 -
 pkgs/development/python-modules/vg/default.nix           | 1 -
 pkgs/development/python-modules/virtualenv/default.nix   | 1 -
 pkgs/development/python-modules/volvooncall/default.nix  | 2 --
 .../development/python-modules/w1thermsensor/default.nix | 3 ---
 .../python-modules/wagtail-modeladmin/default.nix        | 6 ------
 pkgs/development/python-modules/warlock/default.nix      | 1 -
 pkgs/development/python-modules/weasyprint/default.nix   | 1 -
 pkgs/development/python-modules/wifi/default.nix         | 1 -
 .../python-modules/xarray-einstats/default.nix           | 1 -
 pkgs/development/python-modules/xlib/default.nix         | 1 -
 pkgs/development/python-modules/yamlfix/default.nix      | 1 -
 pkgs/development/python-modules/zamg/default.nix         | 1 -
 pkgs/development/python-modules/zigpy-cc/default.nix     | 1 -
 pkgs/development/python-modules/zulip/default.nix        | 1 -
 256 files changed, 1 insertion(+), 343 deletions(-)

diff --git a/pkgs/development/python-modules/adb-shell/default.nix b/pkgs/development/python-modules/adb-shell/default.nix
index ed62a5304618..a7347c080d78 100644
--- a/pkgs/development/python-modules/adb-shell/default.nix
+++ b/pkgs/development/python-modules/adb-shell/default.nix
@@ -9,7 +9,6 @@
   libusb1,
   mock,
   pyasn1,
-  pythonAtLeast,
   pycryptodome,
   pytestCheckHook,
   rsa,
diff --git a/pkgs/development/python-modules/aiobiketrax/default.nix b/pkgs/development/python-modules/aiobiketrax/default.nix
index b07dda7f5171..83daf70e02b6 100644
--- a/pkgs/development/python-modules/aiobiketrax/default.nix
+++ b/pkgs/development/python-modules/aiobiketrax/default.nix
@@ -6,7 +6,6 @@
   fetchFromGitHub,
   poetry-core,
   pyjwt,
-  pytest-aiohttp,
   pytestCheckHook,
   python-dateutil,
   pythonOlder,
diff --git a/pkgs/development/python-modules/aiolifx-themes/default.nix b/pkgs/development/python-modules/aiolifx-themes/default.nix
index 7d70d8369472..cfad7ea83e96 100644
--- a/pkgs/development/python-modules/aiolifx-themes/default.nix
+++ b/pkgs/development/python-modules/aiolifx-themes/default.nix
@@ -8,7 +8,6 @@
   pytest-asyncio,
   pytestCheckHook,
   pythonOlder,
-  typer,
 }:
 
 buildPythonPackage rec {
diff --git a/pkgs/development/python-modules/aiorwlock/default.nix b/pkgs/development/python-modules/aiorwlock/default.nix
index 1a1de43c0886..f5033ae3431e 100644
--- a/pkgs/development/python-modules/aiorwlock/default.nix
+++ b/pkgs/development/python-modules/aiorwlock/default.nix
@@ -3,7 +3,6 @@
   fetchPypi,
   lib,
   pytest-asyncio,
-  pytest-cov,
   pytestCheckHook,
 }:
 
diff --git a/pkgs/development/python-modules/albumentations/default.nix b/pkgs/development/python-modules/albumentations/default.nix
index 570f6aedfcd0..a7bc2d525140 100644
--- a/pkgs/development/python-modules/albumentations/default.nix
+++ b/pkgs/development/python-modules/albumentations/default.nix
@@ -16,8 +16,6 @@
   pyyaml,
   scikit-image,
   scikit-learn,
-  scipy,
-  typing-extensions,
 
   deepdiff,
   pytestCheckHook,
diff --git a/pkgs/development/python-modules/ansible-navigator/default.nix b/pkgs/development/python-modules/ansible-navigator/default.nix
index 5d767a4fab43..96e6330f3815 100644
--- a/pkgs/development/python-modules/ansible-navigator/default.nix
+++ b/pkgs/development/python-modules/ansible-navigator/default.nix
@@ -3,7 +3,6 @@
   pkgs,
   python3Packages,
   podman,
-  oniguruma,
   fetchPypi,
   buildPythonPackage,
 }:
diff --git a/pkgs/development/python-modules/apispec/default.nix b/pkgs/development/python-modules/apispec/default.nix
index 1b156fe00521..2ca9be416c8f 100644
--- a/pkgs/development/python-modules/apispec/default.nix
+++ b/pkgs/development/python-modules/apispec/default.nix
@@ -11,7 +11,6 @@
   pytestCheckHook,
   pythonOlder,
   pyyaml,
-  setuptools,
 }:
 
 buildPythonPackage rec {
diff --git a/pkgs/development/python-modules/asdf-astropy/default.nix b/pkgs/development/python-modules/asdf-astropy/default.nix
index 1ee09ad98332..a883fc87af81 100644
--- a/pkgs/development/python-modules/asdf-astropy/default.nix
+++ b/pkgs/development/python-modules/asdf-astropy/default.nix
@@ -15,8 +15,6 @@
   scipy,
   setuptools-scm,
   setuptools,
-  tomli,
-  wheel,
 }:
 
 buildPythonPackage rec {
diff --git a/pkgs/development/python-modules/atom/default.nix b/pkgs/development/python-modules/atom/default.nix
index 05f8cdff4ccb..f858eb07be9a 100644
--- a/pkgs/development/python-modules/atom/default.nix
+++ b/pkgs/development/python-modules/atom/default.nix
@@ -3,7 +3,6 @@
   buildPythonPackage,
   fetchFromGitHub,
   setuptools-scm,
-  future,
   cppy,
   pytestCheckHook,
   pythonOlder,
diff --git a/pkgs/development/python-modules/awswrangler/default.nix b/pkgs/development/python-modules/awswrangler/default.nix
index b2766add2dd6..6ad84623a681 100644
--- a/pkgs/development/python-modules/awswrangler/default.nix
+++ b/pkgs/development/python-modules/awswrangler/default.nix
@@ -1,5 +1,4 @@
 {
-  backoff,
   sparqlwrapper,
   boto3,
   buildPythonPackage,
diff --git a/pkgs/development/python-modules/azure-mgmt-containerinstance/default.nix b/pkgs/development/python-modules/azure-mgmt-containerinstance/default.nix
index 3b0c9ecfe20a..aa25c6ad0e9d 100644
--- a/pkgs/development/python-modules/azure-mgmt-containerinstance/default.nix
+++ b/pkgs/development/python-modules/azure-mgmt-containerinstance/default.nix
@@ -6,7 +6,6 @@
   msrestazure,
   azure-common,
   azure-mgmt-core,
-  azure-mgmt-nspkg,
   pythonOlder,
 }:
 
diff --git a/pkgs/development/python-modules/azure-mgmt-containerservice/default.nix b/pkgs/development/python-modules/azure-mgmt-containerservice/default.nix
index 0244ab07e799..68d45218f788 100644
--- a/pkgs/development/python-modules/azure-mgmt-containerservice/default.nix
+++ b/pkgs/development/python-modules/azure-mgmt-containerservice/default.nix
@@ -2,7 +2,6 @@
   lib,
   azure-common,
   azure-mgmt-core,
-  azure-mgmt-nspkg,
   buildPythonPackage,
   fetchPypi,
   isodate,
diff --git a/pkgs/development/python-modules/azure-mgmt-deploymentmanager/default.nix b/pkgs/development/python-modules/azure-mgmt-deploymentmanager/default.nix
index 288875586b6b..6370b33bd372 100644
--- a/pkgs/development/python-modules/azure-mgmt-deploymentmanager/default.nix
+++ b/pkgs/development/python-modules/azure-mgmt-deploymentmanager/default.nix
@@ -5,7 +5,6 @@
   buildPythonPackage,
   fetchPypi,
   msrest,
-  msrestazure,
   pythonOlder,
   setuptools,
 }:
diff --git a/pkgs/development/python-modules/azure-search-documents/default.nix b/pkgs/development/python-modules/azure-search-documents/default.nix
index 63672e0c69e2..b6c26610b205 100644
--- a/pkgs/development/python-modules/azure-search-documents/default.nix
+++ b/pkgs/development/python-modules/azure-search-documents/default.nix
@@ -6,7 +6,6 @@
   azure-common,
   azure-core,
   isodate,
-  pytestCheckHook,
 }:
 
 buildPythonPackage rec {
diff --git a/pkgs/development/python-modules/azure-storage-file-share/default.nix b/pkgs/development/python-modules/azure-storage-file-share/default.nix
index 12d69e33acb6..9a3ed6f0a1e9 100644
--- a/pkgs/development/python-modules/azure-storage-file-share/default.nix
+++ b/pkgs/development/python-modules/azure-storage-file-share/default.nix
@@ -5,7 +5,6 @@
   cryptography,
   fetchPypi,
   isodate,
-  msrest,
   pythonOlder,
   setuptools,
   typing-extensions,
diff --git a/pkgs/development/python-modules/base2048/default.nix b/pkgs/development/python-modules/base2048/default.nix
index 3f8ecf0c58b1..e092fecc1c1c 100644
--- a/pkgs/development/python-modules/base2048/default.nix
+++ b/pkgs/development/python-modules/base2048/default.nix
@@ -6,7 +6,6 @@
   fetchFromGitHub,
   frelatage,
   libiconv,
-  maturin,
   pytestCheckHook,
   pythonOlder,
   rustc,
diff --git a/pkgs/development/python-modules/basemap-data/default.nix b/pkgs/development/python-modules/basemap-data/default.nix
index 41563a517e42..f50feac37d48 100644
--- a/pkgs/development/python-modules/basemap-data/default.nix
+++ b/pkgs/development/python-modules/basemap-data/default.nix
@@ -1,16 +1,7 @@
 {
   lib,
   buildPythonPackage,
-  pythonAtLeast,
   basemap,
-  cython,
-  geos,
-  numpy,
-  matplotlib,
-  pyproj,
-  pyshp,
-  python,
-  setuptools,
 }:
 
 buildPythonPackage rec {
diff --git a/pkgs/development/python-modules/basemap/default.nix b/pkgs/development/python-modules/basemap/default.nix
index 618e8936f2c0..7e435d08fa31 100644
--- a/pkgs/development/python-modules/basemap/default.nix
+++ b/pkgs/development/python-modules/basemap/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  pythonAtLeast,
   basemap-data,
   cython,
   geos,
diff --git a/pkgs/development/python-modules/baycomp/default.nix b/pkgs/development/python-modules/baycomp/default.nix
index 3eb45a2808ee..34a7a81333e8 100644
--- a/pkgs/development/python-modules/baycomp/default.nix
+++ b/pkgs/development/python-modules/baycomp/default.nix
@@ -4,7 +4,6 @@
   fetchPypi,
   numpy,
   scipy,
-  scikit-learn,
   matplotlib,
   unittestCheckHook,
 }:
diff --git a/pkgs/development/python-modules/bcrypt/3.nix b/pkgs/development/python-modules/bcrypt/3.nix
index 86b9361ff4ff..7d0f4235277c 100644
--- a/pkgs/development/python-modules/bcrypt/3.nix
+++ b/pkgs/development/python-modules/bcrypt/3.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   setuptools,
-  isPyPy,
   fetchPypi,
   pythonOlder,
   cffi,
diff --git a/pkgs/development/python-modules/bencode-py/default.nix b/pkgs/development/python-modules/bencode-py/default.nix
index 7221c1e42c0c..3620f34fa701 100644
--- a/pkgs/development/python-modules/bencode-py/default.nix
+++ b/pkgs/development/python-modules/bencode-py/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   fetchPypi,
-  python,
   pbr,
   pytestCheckHook,
 }:
diff --git a/pkgs/development/python-modules/bencoder/default.nix b/pkgs/development/python-modules/bencoder/default.nix
index 971588282320..f8be50a99e27 100644
--- a/pkgs/development/python-modules/bencoder/default.nix
+++ b/pkgs/development/python-modules/bencoder/default.nix
@@ -2,7 +2,6 @@
   lib,
   fetchPypi,
   buildPythonPackage,
-  setuptools,
 }:
 buildPythonPackage rec {
   pname = "bencoder";
diff --git a/pkgs/development/python-modules/boto/default.nix b/pkgs/development/python-modules/boto/default.nix
index 9d676c3612f6..0d352c9e2c52 100644
--- a/pkgs/development/python-modules/boto/default.nix
+++ b/pkgs/development/python-modules/boto/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   fetchPypi,
-  pythonAtLeast,
   python,
   nose,
   mock,
diff --git a/pkgs/development/python-modules/bpycv/default.nix b/pkgs/development/python-modules/bpycv/default.nix
index a04cb8c79de4..97fd086b1f5c 100644
--- a/pkgs/development/python-modules/bpycv/default.nix
+++ b/pkgs/development/python-modules/bpycv/default.nix
@@ -4,16 +4,13 @@
   beautifulsoup4,
   blender,
   boxx,
-  bpycv,
   buildPythonPackage,
   fetchFromGitHub,
   fetchPypi,
   minexr,
   opencv4,
-  python3Packages,
   requests,
   runCommand,
-  writeText,
   zcs,
 }:
 
diff --git a/pkgs/development/python-modules/bpython/default.nix b/pkgs/development/python-modules/bpython/default.nix
index e6dd4a3f082b..15f562185e1b 100644
--- a/pkgs/development/python-modules/bpython/default.nix
+++ b/pkgs/development/python-modules/bpython/default.nix
@@ -12,7 +12,6 @@
   pyperclip,
   pyxdg,
   requests,
-  substituteAll,
   typing-extensions,
   urwid,
   watchdog,
diff --git a/pkgs/development/python-modules/brelpy/default.nix b/pkgs/development/python-modules/brelpy/default.nix
index 96e0d4726545..b5edbe1e1aef 100644
--- a/pkgs/development/python-modules/brelpy/default.nix
+++ b/pkgs/development/python-modules/brelpy/default.nix
@@ -3,7 +3,6 @@
   buildPythonPackage,
   fetchPypi,
   pycryptodome,
-  pygithub,
   pythonOlder,
 }:
 
diff --git a/pkgs/development/python-modules/brother-ql/default.nix b/pkgs/development/python-modules/brother-ql/default.nix
index ccf512a05db2..10d0a020d363 100644
--- a/pkgs/development/python-modules/brother-ql/default.nix
+++ b/pkgs/development/python-modules/brother-ql/default.nix
@@ -6,8 +6,6 @@
   packbits,
   pillow,
   pyusb,
-  pytest,
-  mock,
   click,
   attrs,
   lib,
diff --git a/pkgs/development/python-modules/bundlewrap/default.nix b/pkgs/development/python-modules/bundlewrap/default.nix
index dcafcf140848..35790227d5e5 100644
--- a/pkgs/development/python-modules/bundlewrap/default.nix
+++ b/pkgs/development/python-modules/bundlewrap/default.nix
@@ -7,7 +7,6 @@
   jinja2,
   mako,
   passlib,
-  pytest,
   pyyaml,
   requests,
   rtoml,
diff --git a/pkgs/development/python-modules/cairocffi/default.nix b/pkgs/development/python-modules/cairocffi/default.nix
index e51fb8e45ab6..b871515bc42a 100644
--- a/pkgs/development/python-modules/cairocffi/default.nix
+++ b/pkgs/development/python-modules/cairocffi/default.nix
@@ -6,8 +6,6 @@
   fetchPypi,
   lib,
   substituteAll,
-  makeFontsConf,
-  freefont_ttf,
   pikepdf,
   pytestCheckHook,
   cairo,
diff --git a/pkgs/development/python-modules/canonicaljson/default.nix b/pkgs/development/python-modules/canonicaljson/default.nix
index fa1130778b55..2dffe4fbec02 100644
--- a/pkgs/development/python-modules/canonicaljson/default.nix
+++ b/pkgs/development/python-modules/canonicaljson/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   fetchPypi,
-  frozendict,
   pytestCheckHook,
   pythonOlder,
   setuptools,
diff --git a/pkgs/development/python-modules/catalogue/default.nix b/pkgs/development/python-modules/catalogue/default.nix
index 8b864b6c2b49..0ad13f1f28c2 100644
--- a/pkgs/development/python-modules/catalogue/default.nix
+++ b/pkgs/development/python-modules/catalogue/default.nix
@@ -3,7 +3,6 @@
   buildPythonPackage,
   fetchPypi,
   pytestCheckHook,
-  pythonAtLeast,
   pythonOlder,
   setuptools,
   typing-extensions,
diff --git a/pkgs/development/python-modules/certbot/default.nix b/pkgs/development/python-modules/certbot/default.nix
index a922e5a69d29..ea1873e2c589 100644
--- a/pkgs/development/python-modules/certbot/default.nix
+++ b/pkgs/development/python-modules/certbot/default.nix
@@ -12,12 +12,7 @@
   josepy,
   parsedatetime,
   pyrfc3339,
-  pyopenssl,
   pytz,
-  requests,
-  six,
-  zope-component,
-  zope-interface,
   setuptools,
   dialog,
   gnureadline,
diff --git a/pkgs/development/python-modules/cfn-lint/default.nix b/pkgs/development/python-modules/cfn-lint/default.nix
index 194e3c3ecdb1..d0325a5c21ea 100644
--- a/pkgs/development/python-modules/cfn-lint/default.nix
+++ b/pkgs/development/python-modules/cfn-lint/default.nix
@@ -15,7 +15,6 @@
   pyyaml,
   regex,
   sarif-om,
-  setuptools,
   sympy,
 }:
 
diff --git a/pkgs/development/python-modules/checkdmarc/default.nix b/pkgs/development/python-modules/checkdmarc/default.nix
index bed41e7d9f47..4a17afb2f1b3 100644
--- a/pkgs/development/python-modules/checkdmarc/default.nix
+++ b/pkgs/development/python-modules/checkdmarc/default.nix
@@ -8,7 +8,6 @@
   hatchling,
   publicsuffixlist,
   pyleri,
-  iana-etc,
   pytestCheckHook,
   pythonOlder,
   requests,
diff --git a/pkgs/development/python-modules/clarifai/default.nix b/pkgs/development/python-modules/clarifai/default.nix
index b11af61ee129..13654b2a92ec 100644
--- a/pkgs/development/python-modules/clarifai/default.nix
+++ b/pkgs/development/python-modules/clarifai/default.nix
@@ -4,13 +4,9 @@
   clarifai-grpc,
   fetchFromGitHub,
   inquirerpy,
-  llama-index-core,
   numpy,
-  opencv4,
-  pandas,
   pillow,
   pycocotools,
-  pypdf,
   pytestCheckHook,
   pythonOlder,
   pyyaml,
diff --git a/pkgs/development/python-modules/cli-helpers/default.nix b/pkgs/development/python-modules/cli-helpers/default.nix
index 106e4dac7c7c..1d1e2c741b6c 100644
--- a/pkgs/development/python-modules/cli-helpers/default.nix
+++ b/pkgs/development/python-modules/cli-helpers/default.nix
@@ -8,8 +8,6 @@
   pytestCheckHook,
   pygments,
   tabulate,
-  terminaltables,
-  wcwidth,
 }:
 
 buildPythonPackage rec {
diff --git a/pkgs/development/python-modules/contextlib2/default.nix b/pkgs/development/python-modules/contextlib2/default.nix
index 52d2ad50a43d..b72e9a2ec99e 100644
--- a/pkgs/development/python-modules/contextlib2/default.nix
+++ b/pkgs/development/python-modules/contextlib2/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   fetchPypi,
-  python,
   pythonAtLeast,
   pythonOlder,
   unittestCheckHook,
diff --git a/pkgs/development/python-modules/cot/default.nix b/pkgs/development/python-modules/cot/default.nix
index 4bf8d775131e..ac144b26450b 100644
--- a/pkgs/development/python-modules/cot/default.nix
+++ b/pkgs/development/python-modules/cot/default.nix
@@ -8,7 +8,6 @@
   pytest-mock,
   pytestCheckHook,
   pythonAtLeast,
-  pythonOlder,
   pyvmomi,
   qemu,
   requests,
diff --git a/pkgs/development/python-modules/cppe/default.nix b/pkgs/development/python-modules/cppe/default.nix
index e3b007d480e0..f313e3a97ec0 100644
--- a/pkgs/development/python-modules/cppe/default.nix
+++ b/pkgs/development/python-modules/cppe/default.nix
@@ -5,7 +5,6 @@
   cmake,
   cppe,
   eigen,
-  python,
   pybind11,
   numpy,
   h5py,
diff --git a/pkgs/development/python-modules/craft-application/default.nix b/pkgs/development/python-modules/craft-application/default.nix
index 0c1fcdeb1f30..7f986dd9fd1f 100644
--- a/pkgs/development/python-modules/craft-application/default.nix
+++ b/pkgs/development/python-modules/craft-application/default.nix
@@ -21,7 +21,6 @@
   pyyaml,
   responses,
   setuptools-scm,
-  setuptools,
   snap-helpers,
 }:
 
diff --git a/pkgs/development/python-modules/craft-grammar/default.nix b/pkgs/development/python-modules/craft-grammar/default.nix
index 82c0fef4b067..6b920aaa7a4a 100644
--- a/pkgs/development/python-modules/craft-grammar/default.nix
+++ b/pkgs/development/python-modules/craft-grammar/default.nix
@@ -5,8 +5,6 @@
   nix-update-script,
   overrides,
   setuptools,
-  pytest-check,
-  pytest-mock,
   pytestCheckHook,
   pydantic_1,
   pyyaml,
diff --git a/pkgs/development/python-modules/craft-parts/default.nix b/pkgs/development/python-modules/craft-parts/default.nix
index bd0ae84ecd5d..2ad66a7d4a75 100644
--- a/pkgs/development/python-modules/craft-parts/default.nix
+++ b/pkgs/development/python-modules/craft-parts/default.nix
@@ -19,7 +19,6 @@
   hypothesis,
   git,
   squashfsTools,
-  setuptools,
   setuptools-scm,
   stdenv,
 }:
diff --git a/pkgs/development/python-modules/cvxopt/default.nix b/pkgs/development/python-modules/cvxopt/default.nix
index e90fc29092c8..7b4b0c564ef6 100644
--- a/pkgs/development/python-modules/cvxopt/default.nix
+++ b/pkgs/development/python-modules/cvxopt/default.nix
@@ -3,7 +3,6 @@
   buildPythonPackage,
   fetchPypi,
   isPyPy,
-  python,
   blas,
   lapack,
   suitesparse,
diff --git a/pkgs/development/python-modules/datadog/default.nix b/pkgs/development/python-modules/datadog/default.nix
index 185aef5688b3..6df2f77721f9 100644
--- a/pkgs/development/python-modules/datadog/default.nix
+++ b/pkgs/development/python-modules/datadog/default.nix
@@ -9,7 +9,6 @@
   pytest-vcr,
   pytestCheckHook,
   python-dateutil,
-  pythonAtLeast,
   pythonOlder,
   requests,
   vcrpy,
diff --git a/pkgs/development/python-modules/datasette-template-sql/default.nix b/pkgs/development/python-modules/datasette-template-sql/default.nix
index ca77a27ca6ce..5bdb48aa28cb 100644
--- a/pkgs/development/python-modules/datasette-template-sql/default.nix
+++ b/pkgs/development/python-modules/datasette-template-sql/default.nix
@@ -3,7 +3,6 @@
   buildPythonPackage,
   datasette,
   fetchFromGitHub,
-  pytest-asyncio,
   pythonOlder,
 }:
 
diff --git a/pkgs/development/python-modules/datatable/default.nix b/pkgs/development/python-modules/datatable/default.nix
index 1ecc3d89e102..6a7c80ada33e 100644
--- a/pkgs/development/python-modules/datatable/default.nix
+++ b/pkgs/development/python-modules/datatable/default.nix
@@ -4,7 +4,6 @@
   buildPythonPackage,
   fetchFromGitHub,
   pipInstallHook,
-  writeText,
   blessed,
   docutils,
   libcxx,
diff --git a/pkgs/development/python-modules/dbt-bigquery/default.nix b/pkgs/development/python-modules/dbt-bigquery/default.nix
index eb5f6ad2b513..e9eb98b93ca3 100644
--- a/pkgs/development/python-modules/dbt-bigquery/default.nix
+++ b/pkgs/development/python-modules/dbt-bigquery/default.nix
@@ -10,7 +10,6 @@
   pytestCheckHook,
   pythonOlder,
   setuptools,
-  urllib3,
 }:
 
 buildPythonPackage rec {
diff --git a/pkgs/development/python-modules/dbt-semantic-interfaces/default.nix b/pkgs/development/python-modules/dbt-semantic-interfaces/default.nix
index 1c25c806de05..9eb306074a57 100644
--- a/pkgs/development/python-modules/dbt-semantic-interfaces/default.nix
+++ b/pkgs/development/python-modules/dbt-semantic-interfaces/default.nix
@@ -3,7 +3,6 @@
   buildPythonPackage,
   click,
   dateutils,
-  dbt-postgres,
   fetchFromGitHub,
   hatchling,
   hypothesis,
diff --git a/pkgs/development/python-modules/django-appconf/default.nix b/pkgs/development/python-modules/django-appconf/default.nix
index c7dae9135674..2715638ed959 100644
--- a/pkgs/development/python-modules/django-appconf/default.nix
+++ b/pkgs/development/python-modules/django-appconf/default.nix
@@ -4,7 +4,6 @@
   fetchFromGitHub,
   pythonOlder,
   django,
-  six,
   python,
 }:
 
diff --git a/pkgs/development/python-modules/django-graphiql-debug-toolbar/default.nix b/pkgs/development/python-modules/django-graphiql-debug-toolbar/default.nix
index 63140be2e28b..ec3ee3975f80 100644
--- a/pkgs/development/python-modules/django-graphiql-debug-toolbar/default.nix
+++ b/pkgs/development/python-modules/django-graphiql-debug-toolbar/default.nix
@@ -13,7 +13,6 @@
   graphene-django,
 
   # tests
-  python,
   pytest-django,
   pytestCheckHook
 }:
diff --git a/pkgs/development/python-modules/django-oauth-toolkit/default.nix b/pkgs/development/python-modules/django-oauth-toolkit/default.nix
index 139a0d022c15..ae4a56d8790b 100644
--- a/pkgs/development/python-modules/django-oauth-toolkit/default.nix
+++ b/pkgs/development/python-modules/django-oauth-toolkit/default.nix
@@ -12,7 +12,6 @@
   # tests
   djangorestframework,
   pytest-django,
-  pytest-xdist,
   pytest-mock,
   pytestCheckHook,
 }:
diff --git a/pkgs/development/python-modules/django-parler/default.nix b/pkgs/development/python-modules/django-parler/default.nix
index 8f444bd88fb3..b963f709a4d3 100644
--- a/pkgs/development/python-modules/django-parler/default.nix
+++ b/pkgs/development/python-modules/django-parler/default.nix
@@ -3,8 +3,6 @@
   buildPythonPackage,
   django,
   fetchFromGitHub,
-  pytest,
-  pytest-django,
   pythonOlder,
   python,
 }:
diff --git a/pkgs/development/python-modules/django-picklefield/default.nix b/pkgs/development/python-modules/django-picklefield/default.nix
index 29a5bab572c8..25b9e1c34c8d 100644
--- a/pkgs/development/python-modules/django-picklefield/default.nix
+++ b/pkgs/development/python-modules/django-picklefield/default.nix
@@ -3,8 +3,6 @@
   buildPythonPackage,
   fetchFromGitHub,
   django,
-  pytest,
-  pytest-django,
   python,
 }:
 
diff --git a/pkgs/development/python-modules/django-scheduler/default.nix b/pkgs/development/python-modules/django-scheduler/default.nix
index 0635f69631a2..f03dd71d0e3a 100644
--- a/pkgs/development/python-modules/django-scheduler/default.nix
+++ b/pkgs/development/python-modules/django-scheduler/default.nix
@@ -4,8 +4,6 @@
   django,
   fetchFromGitHub,
   icalendar,
-  pytest,
-  pytest-django,
   python,
   python-dateutil,
   pythonOlder,
diff --git a/pkgs/development/python-modules/dukpy/default.nix b/pkgs/development/python-modules/dukpy/default.nix
index e6a44449106f..453d68e8534e 100644
--- a/pkgs/development/python-modules/dukpy/default.nix
+++ b/pkgs/development/python-modules/dukpy/default.nix
@@ -6,7 +6,6 @@
   mutf8,
   webassets,
   pytestCheckHook,
-  pytest-cov,
   mock,
 }:
 
diff --git a/pkgs/development/python-modules/e3-core/default.nix b/pkgs/development/python-modules/e3-core/default.nix
index 2701b845234e..3c001d39392a 100644
--- a/pkgs/development/python-modules/e3-core/default.nix
+++ b/pkgs/development/python-modules/e3-core/default.nix
@@ -2,16 +2,11 @@
   autoPatchelfHook,
   buildPythonPackage,
   colorama,
-  coverage,
   distro,
   fetchFromGitHub,
-  httpretty,
   lib,
-  mock,
   packaging,
   psutil,
-  pytest,
-  pytest-socket,
   python-dateutil,
   pyyaml,
   requests,
@@ -20,10 +15,7 @@
   stdenv,
   setuptools,
   stevedore,
-  tomlkit,
-  tox,
   tqdm,
-  typeguard,
 }:
 
 buildPythonPackage rec {
diff --git a/pkgs/development/python-modules/elasticsearch8/default.nix b/pkgs/development/python-modules/elasticsearch8/default.nix
index 8c36c4af08d6..3d3594ae4b34 100644
--- a/pkgs/development/python-modules/elasticsearch8/default.nix
+++ b/pkgs/development/python-modules/elasticsearch8/default.nix
@@ -8,7 +8,6 @@
   pythonOlder,
   requests,
   setuptools,
-  urllib3,
 }:
 
 buildPythonPackage rec {
diff --git a/pkgs/development/python-modules/emailthreads/default.nix b/pkgs/development/python-modules/emailthreads/default.nix
index 44ea2d3aa87e..b18d0f1e6d7b 100644
--- a/pkgs/development/python-modules/emailthreads/default.nix
+++ b/pkgs/development/python-modules/emailthreads/default.nix
@@ -2,7 +2,6 @@
   lib,
   fetchFromGitHub,
   buildPythonPackage,
-  python,
   isPy3k,
   unittestCheckHook,
 }:
diff --git a/pkgs/development/python-modules/entrypoints/default.nix b/pkgs/development/python-modules/entrypoints/default.nix
index ad775b4a5772..5277106f01d2 100644
--- a/pkgs/development/python-modules/entrypoints/default.nix
+++ b/pkgs/development/python-modules/entrypoints/default.nix
@@ -4,7 +4,6 @@
   pythonOlder,
   fetchPypi,
   flit-core,
-  configparser,
   pytestCheckHook,
 }:
 
diff --git a/pkgs/development/python-modules/envisage/default.nix b/pkgs/development/python-modules/envisage/default.nix
index 30b450719b5f..9c6e90c8d048 100644
--- a/pkgs/development/python-modules/envisage/default.nix
+++ b/pkgs/development/python-modules/envisage/default.nix
@@ -3,10 +3,8 @@
   apptools,
   buildPythonPackage,
   fetchPypi,
-  ipython,
   pyface,
   pytestCheckHook,
-  pythonAtLeast,
   pythonOlder,
   setuptools,
   traits,
diff --git a/pkgs/development/python-modules/essentials-openapi/default.nix b/pkgs/development/python-modules/essentials-openapi/default.nix
index f63b1dfa7a2d..7438c2ef6e98 100644
--- a/pkgs/development/python-modules/essentials-openapi/default.nix
+++ b/pkgs/development/python-modules/essentials-openapi/default.nix
@@ -11,7 +11,6 @@
   markupsafe,
   pydantic,
   pytestCheckHook,
-  pythonImportsCheckHook,
   pyyaml,
   rich,
   setuptools,
diff --git a/pkgs/development/python-modules/essentials/default.nix b/pkgs/development/python-modules/essentials/default.nix
index 7dd8adcccd71..e94a3ccf98b8 100644
--- a/pkgs/development/python-modules/essentials/default.nix
+++ b/pkgs/development/python-modules/essentials/default.nix
@@ -3,7 +3,6 @@
   fetchFromGitHub,
   setuptools,
   pytestCheckHook,
-  pythonImportsCheckHook,
   lib,
 }:
 buildPythonPackage rec {
diff --git a/pkgs/development/python-modules/ete3/default.nix b/pkgs/development/python-modules/ete3/default.nix
index 2aa4e65dce0b..ee5881128336 100644
--- a/pkgs/development/python-modules/ete3/default.nix
+++ b/pkgs/development/python-modules/ete3/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   fetchPypi,
-  isPy3k,
   numpy,
   six,
   withTreeVisualization ? false,
diff --git a/pkgs/development/python-modules/eventlet/default.nix b/pkgs/development/python-modules/eventlet/default.nix
index c73cb2a04951..5fa638ddddd5 100644
--- a/pkgs/development/python-modules/eventlet/default.nix
+++ b/pkgs/development/python-modules/eventlet/default.nix
@@ -3,7 +3,6 @@
   stdenv,
   buildPythonPackage,
   fetchFromGitHub,
-  pythonAtLeast,
 
   # build-system
   hatch-vcs,
diff --git a/pkgs/development/python-modules/extension-helpers/default.nix b/pkgs/development/python-modules/extension-helpers/default.nix
index 56f6a8f4d0a8..d8429d0869ee 100644
--- a/pkgs/development/python-modules/extension-helpers/default.nix
+++ b/pkgs/development/python-modules/extension-helpers/default.nix
@@ -1,7 +1,6 @@
 {
   lib,
   buildPythonPackage,
-  cython,
   fetchFromGitHub,
   pip,
   pytestCheckHook,
@@ -9,7 +8,6 @@
   setuptools-scm,
   setuptools,
   tomli,
-  wheel,
 }:
 
 buildPythonPackage rec {
diff --git a/pkgs/development/python-modules/eyed3/default.nix b/pkgs/development/python-modules/eyed3/default.nix
index 3b9c528b85b1..7efaaa64937f 100644
--- a/pkgs/development/python-modules/eyed3/default.nix
+++ b/pkgs/development/python-modules/eyed3/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   fetchPypi,
-  python,
   isPyPy,
   six,
   filetype,
diff --git a/pkgs/development/python-modules/fakeredis/default.nix b/pkgs/development/python-modules/fakeredis/default.nix
index 61f90aee211f..b2f0b9c08fad 100644
--- a/pkgs/development/python-modules/fakeredis/default.nix
+++ b/pkgs/development/python-modules/fakeredis/default.nix
@@ -6,7 +6,6 @@
   jsonpath-ng,
   lupa,
   poetry-core,
-  pybloom-live,
   pyprobables,
   pytest-asyncio,
   pytest-mock,
diff --git a/pkgs/development/python-modules/farama-notifications/default.nix b/pkgs/development/python-modules/farama-notifications/default.nix
index 1fc964a56017..c04c3a50a584 100644
--- a/pkgs/development/python-modules/farama-notifications/default.nix
+++ b/pkgs/development/python-modules/farama-notifications/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  numpy,
   setuptools,
 }:
 
diff --git a/pkgs/development/python-modules/fastai/default.nix b/pkgs/development/python-modules/fastai/default.nix
index 884c51f65efc..620b992fb202 100644
--- a/pkgs/development/python-modules/fastai/default.nix
+++ b/pkgs/development/python-modules/fastai/default.nix
@@ -5,7 +5,6 @@
   fastprogress,
   fastcore,
   fastdownload,
-  torch,
   torchvision,
   matplotlib,
   pillow,
diff --git a/pkgs/development/python-modules/fiblary3-fork/default.nix b/pkgs/development/python-modules/fiblary3-fork/default.nix
index ac7d3215593b..ab971979d692 100644
--- a/pkgs/development/python-modules/fiblary3-fork/default.nix
+++ b/pkgs/development/python-modules/fiblary3-fork/default.nix
@@ -1,7 +1,6 @@
 {
   lib,
   buildPythonPackage,
-  isPy3k,
   fetchPypi,
   fixtures,
   jsonpatch,
@@ -12,7 +11,6 @@
   requests,
   requests-mock,
   six,
-  sphinx,
   testtools,
 }:
 
diff --git a/pkgs/development/python-modules/formulaic/default.nix b/pkgs/development/python-modules/formulaic/default.nix
index 93f777746791..ee149c96832c 100644
--- a/pkgs/development/python-modules/formulaic/default.nix
+++ b/pkgs/development/python-modules/formulaic/default.nix
@@ -3,7 +3,6 @@
   astor,
   buildPythonPackage,
   fetchFromGitHub,
-  git,
   hatch-vcs,
   hatchling,
   interface-meta,
diff --git a/pkgs/development/python-modules/freertos-gdb/default.nix b/pkgs/development/python-modules/freertos-gdb/default.nix
index 70a7c8efa31a..f93292576213 100644
--- a/pkgs/development/python-modules/freertos-gdb/default.nix
+++ b/pkgs/development/python-modules/freertos-gdb/default.nix
@@ -1,4 +1,4 @@
-{ lib, pkg-config, fetchPypi, buildPythonPackage }:
+{ lib, fetchPypi, buildPythonPackage }:
 
 buildPythonPackage rec {
   pname = "freertos-gdb";
diff --git a/pkgs/development/python-modules/frozendict/default.nix b/pkgs/development/python-modules/frozendict/default.nix
index fa2441e82923..6e1d469ba34f 100644
--- a/pkgs/development/python-modules/frozendict/default.nix
+++ b/pkgs/development/python-modules/frozendict/default.nix
@@ -4,7 +4,6 @@
   fetchFromGitHub,
   setuptools,
   pytestCheckHook,
-  pythonAtLeast,
   pythonOlder,
 }:
 
diff --git a/pkgs/development/python-modules/funcparserlib/default.nix b/pkgs/development/python-modules/funcparserlib/default.nix
index abe8fb25d68e..4c67565fd5f3 100644
--- a/pkgs/development/python-modules/funcparserlib/default.nix
+++ b/pkgs/development/python-modules/funcparserlib/default.nix
@@ -3,7 +3,6 @@
   buildPythonPackage,
   fetchFromGitHub,
   poetry-core,
-  python,
   pytestCheckHook,
   pythonOlder,
   six,
diff --git a/pkgs/development/python-modules/fx2/default.nix b/pkgs/development/python-modules/fx2/default.nix
index 4aca7ba229d4..7e99404d942a 100644
--- a/pkgs/development/python-modules/fx2/default.nix
+++ b/pkgs/development/python-modules/fx2/default.nix
@@ -1,7 +1,6 @@
 {
   lib,
   buildPythonPackage,
-  python,
   fetchFromGitHub,
   sdcc,
   libusb1,
diff --git a/pkgs/development/python-modules/gcs-oauth2-boto-plugin/default.nix b/pkgs/development/python-modules/gcs-oauth2-boto-plugin/default.nix
index 87f9e361feaa..0cb900cffb8d 100644
--- a/pkgs/development/python-modules/gcs-oauth2-boto-plugin/default.nix
+++ b/pkgs/development/python-modules/gcs-oauth2-boto-plugin/default.nix
@@ -2,7 +2,6 @@
   lib,
   boto,
   buildPythonPackage,
-  fasteners,
   fetchFromGitHub,
   freezegun,
   google-reauth,
diff --git a/pkgs/development/python-modules/gensim/default.nix b/pkgs/development/python-modules/gensim/default.nix
index c005662068ca..61ce59689b64 100644
--- a/pkgs/development/python-modules/gensim/default.nix
+++ b/pkgs/development/python-modules/gensim/default.nix
@@ -8,7 +8,6 @@
   numpy,
   scipy,
   smart-open,
-  testfixtures,
   pyemd,
   pytestCheckHook,
   pythonOlder,
diff --git a/pkgs/development/python-modules/gerbonara/default.nix b/pkgs/development/python-modules/gerbonara/default.nix
index 0aba56617e82..46a226f5637d 100644
--- a/pkgs/development/python-modules/gerbonara/default.nix
+++ b/pkgs/development/python-modules/gerbonara/default.nix
@@ -4,7 +4,6 @@
   fetchFromGitHub,
   gitUpdater,
   setuptools,
-  pytest,
   click,
   numpy,
   scipy,
diff --git a/pkgs/development/python-modules/gevent-socketio/default.nix b/pkgs/development/python-modules/gevent-socketio/default.nix
index 66afd40e9ecb..aa592a876e1b 100644
--- a/pkgs/development/python-modules/gevent-socketio/default.nix
+++ b/pkgs/development/python-modules/gevent-socketio/default.nix
@@ -4,7 +4,6 @@
   fetchPypi,
   gevent,
   gevent-websocket,
-  mock,
   versiontools,
   pythonOlder,
 }:
diff --git a/pkgs/development/python-modules/geventhttpclient/default.nix b/pkgs/development/python-modules/geventhttpclient/default.nix
index 478faeaeb3c3..230d8f300e29 100644
--- a/pkgs/development/python-modules/geventhttpclient/default.nix
+++ b/pkgs/development/python-modules/geventhttpclient/default.nix
@@ -6,11 +6,9 @@
   dpkt,
   fetchFromGitHub,
   gevent,
-  llhttp,
   pytestCheckHook,
   pythonOlder,
   setuptools,
-  six,
   stdenv,
   urllib3,
 }:
diff --git a/pkgs/development/python-modules/git-annex-adapter/default.nix b/pkgs/development/python-modules/git-annex-adapter/default.nix
index 07f546d41571..7778ecd9ca88 100644
--- a/pkgs/development/python-modules/git-annex-adapter/default.nix
+++ b/pkgs/development/python-modules/git-annex-adapter/default.nix
@@ -8,7 +8,6 @@
   gitMinimal,
   pygit2,
   pytestCheckHook,
-  python,
   pythonOlder,
   setuptools,
   substituteAll,
diff --git a/pkgs/development/python-modules/gitpython/default.nix b/pkgs/development/python-modules/gitpython/default.nix
index a7f45bd7b3db..8b6e93e2fe80 100644
--- a/pkgs/development/python-modules/gitpython/default.nix
+++ b/pkgs/development/python-modules/gitpython/default.nix
@@ -6,7 +6,6 @@
   gitdb,
   pkgs,
   pythonOlder,
-  substituteAll,
   typing-extensions,
 }:
 
diff --git a/pkgs/development/python-modules/gradio/client.nix b/pkgs/development/python-modules/gradio/client.nix
index 1c7a51dd2aa8..1e87a7ad652a 100644
--- a/pkgs/development/python-modules/gradio/client.nix
+++ b/pkgs/development/python-modules/gradio/client.nix
@@ -14,7 +14,6 @@
   httpx,
   huggingface-hub,
   packaging,
-  requests,
   typing-extensions,
   websockets,
   # checkInputs
diff --git a/pkgs/development/python-modules/green/default.nix b/pkgs/development/python-modules/green/default.nix
index 054d632064a1..96792daa628d 100644
--- a/pkgs/development/python-modules/green/default.nix
+++ b/pkgs/development/python-modules/green/default.nix
@@ -3,7 +3,6 @@
   buildPythonPackage,
   pythonOlder,
   fetchPypi,
-  django,
   colorama,
   coverage,
   unidecode,
diff --git a/pkgs/development/python-modules/gwcs/default.nix b/pkgs/development/python-modules/gwcs/default.nix
index a6dd4fcae507..07b235b41080 100644
--- a/pkgs/development/python-modules/gwcs/default.nix
+++ b/pkgs/development/python-modules/gwcs/default.nix
@@ -13,7 +13,6 @@
   scipy,
   setuptools-scm,
   setuptools,
-  tomli,
 }:
 
 buildPythonPackage rec {
diff --git a/pkgs/development/python-modules/hahomematic/default.nix b/pkgs/development/python-modules/hahomematic/default.nix
index 9e48a5da5b9c..8f4bece7140f 100644
--- a/pkgs/development/python-modules/hahomematic/default.nix
+++ b/pkgs/development/python-modules/hahomematic/default.nix
@@ -12,8 +12,6 @@
   pythonOlder,
   setuptools,
   voluptuous,
-  websocket-client,
-  xmltodict,
 }:
 
 buildPythonPackage rec {
diff --git a/pkgs/development/python-modules/hatch-regex-commit/default.nix b/pkgs/development/python-modules/hatch-regex-commit/default.nix
index 9cd936d5798f..5c8afe46301c 100644
--- a/pkgs/development/python-modules/hatch-regex-commit/default.nix
+++ b/pkgs/development/python-modules/hatch-regex-commit/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  hatch-regex-commit,
   hatchling,
   pythonOlder,
 }:
diff --git a/pkgs/development/python-modules/highdicom/default.nix b/pkgs/development/python-modules/highdicom/default.nix
index 65ba5d8bd79a..25148892a0b4 100644
--- a/pkgs/development/python-modules/highdicom/default.nix
+++ b/pkgs/development/python-modules/highdicom/default.nix
@@ -10,7 +10,6 @@
   pydicom,
   pylibjpeg,
   pylibjpeg-libjpeg,
-  pylibjpeg-openjpeg,
 }:
 
 let
diff --git a/pkgs/development/python-modules/hsh/default.nix b/pkgs/development/python-modules/hsh/default.nix
index 0b724c03d089..f7efbc14e8ae 100644
--- a/pkgs/development/python-modules/hsh/default.nix
+++ b/pkgs/development/python-modules/hsh/default.nix
@@ -6,7 +6,6 @@
   unittestCheckHook,
   pexpect,
   naked,
-  nix-update-script,
   setuptools,
   wheel,
 }:
diff --git a/pkgs/development/python-modules/httpie/default.nix b/pkgs/development/python-modules/httpie/default.nix
index 9802b960702f..381eba4f5fcc 100644
--- a/pkgs/development/python-modules/httpie/default.nix
+++ b/pkgs/development/python-modules/httpie/default.nix
@@ -5,7 +5,6 @@
   fetchFromGitHub,
   installShellFiles,
   pandoc,
-  pythonOlder,
   # BuildInputs
   charset-normalizer,
   defusedxml,
@@ -16,7 +15,6 @@
   setuptools,
   rich,
   pysocks,
-  # CheckInputs
   pip,
   pytest-httpbin,
   pytest-lazy-fixture,
diff --git a/pkgs/development/python-modules/httplib2/default.nix b/pkgs/development/python-modules/httplib2/default.nix
index 303fccac5608..67e38601cfa5 100644
--- a/pkgs/development/python-modules/httplib2/default.nix
+++ b/pkgs/development/python-modules/httplib2/default.nix
@@ -4,7 +4,6 @@
   buildPythonPackage,
   cryptography,
   fetchFromGitHub,
-  isPy27,
   mock,
   pyparsing,
   pytest-forked,
diff --git a/pkgs/development/python-modules/httpretty/default.nix b/pkgs/development/python-modules/httpretty/default.nix
index 38a386dc19c3..ea38f414e32a 100644
--- a/pkgs/development/python-modules/httpretty/default.nix
+++ b/pkgs/development/python-modules/httpretty/default.nix
@@ -4,7 +4,6 @@
   fetchPypi,
   sure,
   six,
-  pytest,
   freezegun,
   pytestCheckHook,
 }:
diff --git a/pkgs/development/python-modules/httpx-socks/default.nix b/pkgs/development/python-modules/httpx-socks/default.nix
index 1e93ee5ac744..64049235003a 100644
--- a/pkgs/development/python-modules/httpx-socks/default.nix
+++ b/pkgs/development/python-modules/httpx-socks/default.nix
@@ -2,7 +2,6 @@
   lib,
   async-timeout,
   buildPythonPackage,
-  curio,
   fetchFromGitHub,
   flask,
   httpcore,
@@ -14,7 +13,6 @@
   python-socks,
   pythonOlder,
   setuptools,
-  sniffio,
   starlette,
   tiny-proxy,
   trio,
diff --git a/pkgs/development/python-modules/hyperion-py/default.nix b/pkgs/development/python-modules/hyperion-py/default.nix
index faaacf939f8a..6c0285e8cadd 100644
--- a/pkgs/development/python-modules/hyperion-py/default.nix
+++ b/pkgs/development/python-modules/hyperion-py/default.nix
@@ -6,7 +6,6 @@
   fetchpatch,
   pytestCheckHook,
   pythonOlder,
-  pythonAtLeast,
   poetry-core,
   pytest-aiohttp,
   pytest-asyncio,
diff --git a/pkgs/development/python-modules/image-diff/default.nix b/pkgs/development/python-modules/image-diff/default.nix
index ac5a22947a41..1b64799cb0af 100644
--- a/pkgs/development/python-modules/image-diff/default.nix
+++ b/pkgs/development/python-modules/image-diff/default.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  python,
   buildPythonPackage,
   fetchFromGitHub,
   pillow,
diff --git a/pkgs/development/python-modules/imbalanced-learn/default.nix b/pkgs/development/python-modules/imbalanced-learn/default.nix
index ee070a516981..e3bdcc2a059e 100644
--- a/pkgs/development/python-modules/imbalanced-learn/default.nix
+++ b/pkgs/development/python-modules/imbalanced-learn/default.nix
@@ -12,7 +12,6 @@
   scipy,
   tensorflow,
   threadpoolctl,
-  pytest-xdist,
   pytestCheckHook,
 }:
 
diff --git a/pkgs/development/python-modules/import-expression/default.nix b/pkgs/development/python-modules/import-expression/default.nix
index 69a93830c5f6..7dec7e5dadd0 100644
--- a/pkgs/development/python-modules/import-expression/default.nix
+++ b/pkgs/development/python-modules/import-expression/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   fetchPypi,
-  fetchpatch,
   pytestCheckHook,
   astunparse,
   setuptools,
diff --git a/pkgs/development/python-modules/iniconfig/default.nix b/pkgs/development/python-modules/iniconfig/default.nix
index 9db5dcf0af65..fcf045c94411 100644
--- a/pkgs/development/python-modules/iniconfig/default.nix
+++ b/pkgs/development/python-modules/iniconfig/default.nix
@@ -3,7 +3,6 @@
   buildPythonPackage,
   substituteAll,
   fetchPypi,
-  hatch-vcs,
   hatchling,
 }:
 
diff --git a/pkgs/development/python-modules/json2html/default.nix b/pkgs/development/python-modules/json2html/default.nix
index d775450ecf86..8a7ef46d7241 100644
--- a/pkgs/development/python-modules/json2html/default.nix
+++ b/pkgs/development/python-modules/json2html/default.nix
@@ -2,7 +2,6 @@
   buildPythonPackage,
   fetchFromGitHub,
   lib,
-  python3,
   setuptools,
 }:
 
diff --git a/pkgs/development/python-modules/jsonargparse/default.nix b/pkgs/development/python-modules/jsonargparse/default.nix
index 5097a370e82c..a7d0d2ece3b1 100644
--- a/pkgs/development/python-modules/jsonargparse/default.nix
+++ b/pkgs/development/python-modules/jsonargparse/default.nix
@@ -1,7 +1,6 @@
 {
   lib,
   argcomplete,
-  attrs,
   buildPythonPackage,
   docstring-parser,
   fetchFromGitHub,
@@ -9,14 +8,12 @@
   jsonnet,
   jsonschema,
   omegaconf,
-  pydantic,
   pytest-subtests,
   pytestCheckHook,
   pythonOlder,
   pyyaml,
   reconplogger,
   requests,
-  responses,
   ruyaml,
   setuptools,
   types-pyyaml,
diff --git a/pkgs/development/python-modules/kbcstorage/default.nix b/pkgs/development/python-modules/kbcstorage/default.nix
index aeccbe375738..eea875bc398c 100644
--- a/pkgs/development/python-modules/kbcstorage/default.nix
+++ b/pkgs/development/python-modules/kbcstorage/default.nix
@@ -11,7 +11,6 @@
   setuptools,
   setuptools-git-versioning,
   setuptools-scm,
-  unittestCheckHook,
   urllib3,
 }:
 
diff --git a/pkgs/development/python-modules/kurbopy/default.nix b/pkgs/development/python-modules/kurbopy/default.nix
index d084fd43fac6..3542fb60b281 100644
--- a/pkgs/development/python-modules/kurbopy/default.nix
+++ b/pkgs/development/python-modules/kurbopy/default.nix
@@ -4,9 +4,7 @@
   fetchPypi,
   fonttools,
   pytestCheckHook,
-  python,
   rustPlatform,
-  unzip,
 }:
 
 buildPythonPackage rec {
diff --git a/pkgs/development/python-modules/langchain-mongodb/default.nix b/pkgs/development/python-modules/langchain-mongodb/default.nix
index 12c7612cf2e6..360fa099f937 100644
--- a/pkgs/development/python-modules/langchain-mongodb/default.nix
+++ b/pkgs/development/python-modules/langchain-mongodb/default.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  azure-identity,
   buildPythonPackage,
   fetchFromGitHub,
   freezegun,
diff --git a/pkgs/development/python-modules/langchain-openai/default.nix b/pkgs/development/python-modules/langchain-openai/default.nix
index de21629f02c9..58eecb2a9f2a 100644
--- a/pkgs/development/python-modules/langchain-openai/default.nix
+++ b/pkgs/development/python-modules/langchain-openai/default.nix
@@ -1,7 +1,5 @@
 {
   lib,
-  async-timeout,
-  bash,
   buildPythonPackage,
   fetchFromGitHub,
   freezegun,
diff --git a/pkgs/development/python-modules/ldaptor/default.nix b/pkgs/development/python-modules/ldaptor/default.nix
index e1aed9fe9be7..ead49289a35f 100644
--- a/pkgs/development/python-modules/ldaptor/default.nix
+++ b/pkgs/development/python-modules/ldaptor/default.nix
@@ -5,11 +5,9 @@
   twisted,
   passlib,
   pyparsing,
-  service-identity,
   six,
   zope-interface,
   pythonOlder,
-  python,
 }:
 
 buildPythonPackage rec {
diff --git a/pkgs/development/python-modules/maestral/default.nix b/pkgs/development/python-modules/maestral/default.nix
index 11750dd12b0f..52ebece15314 100644
--- a/pkgs/development/python-modules/maestral/default.nix
+++ b/pkgs/development/python-modules/maestral/default.nix
@@ -25,7 +25,6 @@
   typing-extensions,
   watchdog,
   xattr,
-  fetchpatch,
   pytestCheckHook,
   nixosTests,
 }:
diff --git a/pkgs/development/python-modules/mat2/default.nix b/pkgs/development/python-modules/mat2/default.nix
index f1ca3d6d6880..7dc7dcd2d431 100644
--- a/pkgs/development/python-modules/mat2/default.nix
+++ b/pkgs/development/python-modules/mat2/default.nix
@@ -9,7 +9,6 @@
   bubblewrap,
   exiftool,
   ffmpeg,
-  mailcap,
   wrapGAppsHook3,
   gdk-pixbuf,
   gobject-introspection,
diff --git a/pkgs/development/python-modules/mccabe/default.nix b/pkgs/development/python-modules/mccabe/default.nix
index b46d2f5a755f..7c556d0b382f 100644
--- a/pkgs/development/python-modules/mccabe/default.nix
+++ b/pkgs/development/python-modules/mccabe/default.nix
@@ -3,9 +3,6 @@
   buildPythonPackage,
   fetchPypi,
   pytest,
-  hypothesis,
-  hypothesmith,
-  python,
 }:
 
 buildPythonPackage rec {
diff --git a/pkgs/development/python-modules/mdformat-footnote/default.nix b/pkgs/development/python-modules/mdformat-footnote/default.nix
index 759fced98020..9b0e35c2eed2 100644
--- a/pkgs/development/python-modules/mdformat-footnote/default.nix
+++ b/pkgs/development/python-modules/mdformat-footnote/default.nix
@@ -3,8 +3,6 @@
   buildPythonPackage,
   fetchFromGitHub,
   flit-core,
-  linkify-it-py,
-  markdown-it-py,
   mdformat,
   mdit-py-plugins,
   pythonOlder,
diff --git a/pkgs/development/python-modules/mdformat-frontmatter/default.nix b/pkgs/development/python-modules/mdformat-frontmatter/default.nix
index 335aaae95317..85c054258d76 100644
--- a/pkgs/development/python-modules/mdformat-frontmatter/default.nix
+++ b/pkgs/development/python-modules/mdformat-frontmatter/default.nix
@@ -3,8 +3,6 @@
   buildPythonPackage,
   fetchFromGitHub,
   flit-core,
-  linkify-it-py,
-  markdown-it-py,
   mdformat,
   mdit-py-plugins,
   ruamel-yaml,
diff --git a/pkgs/development/python-modules/mdformat-simple-breaks/default.nix b/pkgs/development/python-modules/mdformat-simple-breaks/default.nix
index 29a370944110..caeb23a214f3 100644
--- a/pkgs/development/python-modules/mdformat-simple-breaks/default.nix
+++ b/pkgs/development/python-modules/mdformat-simple-breaks/default.nix
@@ -4,7 +4,6 @@
   fetchFromGitHub,
   flit-core,
   mdformat,
-  mdit-py-plugins,
   pythonOlder,
 }:
 
diff --git a/pkgs/development/python-modules/mdformat-tables/default.nix b/pkgs/development/python-modules/mdformat-tables/default.nix
index cf97895b5394..713eefc5ec96 100644
--- a/pkgs/development/python-modules/mdformat-tables/default.nix
+++ b/pkgs/development/python-modules/mdformat-tables/default.nix
@@ -4,7 +4,6 @@
   fetchFromGitHub,
   flit-core,
   mdformat,
-  mdit-py-plugins,
   pytestCheckHook,
   pythonOlder,
 }:
diff --git a/pkgs/development/python-modules/mdformat-toc/default.nix b/pkgs/development/python-modules/mdformat-toc/default.nix
index c48467077d3f..c97e29248c0e 100644
--- a/pkgs/development/python-modules/mdformat-toc/default.nix
+++ b/pkgs/development/python-modules/mdformat-toc/default.nix
@@ -3,7 +3,6 @@
   buildPythonPackage,
   fetchFromGitHub,
   mdformat,
-  mdit-py-plugins,
   poetry-core,
   pytestCheckHook,
   pythonOlder,
diff --git a/pkgs/development/python-modules/mdformat/default.nix b/pkgs/development/python-modules/mdformat/default.nix
index 5d8233dcf2cf..28df80388d87 100644
--- a/pkgs/development/python-modules/mdformat/default.nix
+++ b/pkgs/development/python-modules/mdformat/default.nix
@@ -1,16 +1,13 @@
 {
   lib,
-  buildPythonApplication,
   buildPythonPackage,
   fetchFromGitHub,
   importlib-metadata,
-  makeWrapper,
   markdown-it-py,
   pytestCheckHook,
   pythonOlder,
   setuptools,
   tomli,
-  typing-extensions,
 }:
 
 buildPythonPackage rec {
diff --git a/pkgs/development/python-modules/meson-python/default.nix b/pkgs/development/python-modules/meson-python/default.nix
index a2631209410e..33cc35411bc0 100644
--- a/pkgs/development/python-modules/meson-python/default.nix
+++ b/pkgs/development/python-modules/meson-python/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   fetchPypi,
-  colorama,
   meson,
   ninja,
   pyproject-metadata,
diff --git a/pkgs/development/python-modules/metawear/default.nix b/pkgs/development/python-modules/metawear/default.nix
index e142beb7b973..526e216a2309 100644
--- a/pkgs/development/python-modules/metawear/default.nix
+++ b/pkgs/development/python-modules/metawear/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   fetchPypi,
-  gcc,
   cython,
   boost,
   bluez,
diff --git a/pkgs/development/python-modules/mkdocs-exclude/default.nix b/pkgs/development/python-modules/mkdocs-exclude/default.nix
index 9958faed05c2..431eeb44cc53 100644
--- a/pkgs/development/python-modules/mkdocs-exclude/default.nix
+++ b/pkgs/development/python-modules/mkdocs-exclude/default.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  callPackage,
   buildPythonPackage,
   fetchFromGitHub,
   mkdocs,
diff --git a/pkgs/development/python-modules/mkdocs-git-revision-date-localized-plugin/default.nix b/pkgs/development/python-modules/mkdocs-git-revision-date-localized-plugin/default.nix
index 2b75fe35c0b7..89ea4ba0a5cc 100644
--- a/pkgs/development/python-modules/mkdocs-git-revision-date-localized-plugin/default.nix
+++ b/pkgs/development/python-modules/mkdocs-git-revision-date-localized-plugin/default.nix
@@ -8,7 +8,6 @@
   mkdocs,
   pytz,
   pytestCheckHook,
-  git,
 }:
 
 buildPythonPackage rec {
diff --git a/pkgs/development/python-modules/mkdocs-macros/default.nix b/pkgs/development/python-modules/mkdocs-macros/default.nix
index 1be602360f9f..bc73fe8848e1 100644
--- a/pkgs/development/python-modules/mkdocs-macros/default.nix
+++ b/pkgs/development/python-modules/mkdocs-macros/default.nix
@@ -4,14 +4,10 @@
   buildPythonPackage,
   fetchPypi,
   mkdocs,
-  mkdocs-macros,
-  mkdocs-material,
   jinja2,
   python-dateutil,
   termcolor,
   pyyaml,
-  runCommand,
-  setuptools,
 }:
 
 buildPythonPackage rec {
diff --git a/pkgs/development/python-modules/mkdocs-macros/mkdocs-macros-test.nix b/pkgs/development/python-modules/mkdocs-macros/mkdocs-macros-test.nix
index 3b8b53693b20..75e935d9469c 100644
--- a/pkgs/development/python-modules/mkdocs-macros/mkdocs-macros-test.nix
+++ b/pkgs/development/python-modules/mkdocs-macros/mkdocs-macros-test.nix
@@ -1,10 +1,7 @@
 {
   lib,
-  callPackage,
   buildPythonPackage,
   fetchPypi,
-  runCommand,
-  setuptools,
 }:
 
 # Is required for properly testing mkdocs-macros
diff --git a/pkgs/development/python-modules/mkdocs-redirects/default.nix b/pkgs/development/python-modules/mkdocs-redirects/default.nix
index 485ab55189db..72fced65d1e9 100644
--- a/pkgs/development/python-modules/mkdocs-redirects/default.nix
+++ b/pkgs/development/python-modules/mkdocs-redirects/default.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  callPackage,
   buildPythonPackage,
   fetchFromGitHub,
   mkdocs,
diff --git a/pkgs/development/python-modules/mkdocs-swagger-ui-tag/default.nix b/pkgs/development/python-modules/mkdocs-swagger-ui-tag/default.nix
index 78a146755403..36863323f968 100644
--- a/pkgs/development/python-modules/mkdocs-swagger-ui-tag/default.nix
+++ b/pkgs/development/python-modules/mkdocs-swagger-ui-tag/default.nix
@@ -2,7 +2,6 @@
   lib,
   beautifulsoup4,
   buildPythonPackage,
-  drawio-headless,
   fetchFromGitHub,
   mkdocs,
   pathspec,
diff --git a/pkgs/development/python-modules/mlx/default.nix b/pkgs/development/python-modules/mlx/default.nix
index f922cecadd1b..2084b8c19f75 100644
--- a/pkgs/development/python-modules/mlx/default.nix
+++ b/pkgs/development/python-modules/mlx/default.nix
@@ -7,7 +7,6 @@
   cmake,
   xcbuild,
   zsh,
-  darwin,
   blas,
   lapack,
 }:
diff --git a/pkgs/development/python-modules/molbar/default.nix b/pkgs/development/python-modules/molbar/default.nix
index f69bfb6f17c2..be23018274fa 100644
--- a/pkgs/development/python-modules/molbar/default.nix
+++ b/pkgs/development/python-modules/molbar/default.nix
@@ -1,5 +1,4 @@
 { buildPythonPackage
-, python
 , lib
 , gfortran
 , fetchgit
diff --git a/pkgs/development/python-modules/monai/default.nix b/pkgs/development/python-modules/monai/default.nix
index beefc46c0f44..d190facc17e7 100644
--- a/pkgs/development/python-modules/monai/default.nix
+++ b/pkgs/development/python-modules/monai/default.nix
@@ -4,7 +4,6 @@
   fetchFromGitHub,
   fetchpatch,
   pythonOlder,
-  pythonAtLeast,
   ninja,
   ignite,
   numpy,
diff --git a/pkgs/development/python-modules/mysql-connector/default.nix b/pkgs/development/python-modules/mysql-connector/default.nix
index 228b6bd89f02..e234bbef0e18 100644
--- a/pkgs/development/python-modules/mysql-connector/default.nix
+++ b/pkgs/development/python-modules/mysql-connector/default.nix
@@ -1,7 +1,6 @@
 {
   lib,
   buildPythonPackage,
-  django,
   dnspython,
   fetchFromGitHub,
   protobuf,
diff --git a/pkgs/development/python-modules/napalm/default.nix b/pkgs/development/python-modules/napalm/default.nix
index bfd35c2fd099..c6eeef191ac4 100644
--- a/pkgs/development/python-modules/napalm/default.nix
+++ b/pkgs/development/python-modules/napalm/default.nix
@@ -9,7 +9,6 @@
   cffi,
 
   # dependencies
-  future,
   jinja2,
   junos-eznc,
   lxml,
diff --git a/pkgs/development/python-modules/napari-console/default.nix b/pkgs/development/python-modules/napari-console/default.nix
index a71cad588f1e..1d7e9c596650 100644
--- a/pkgs/development/python-modules/napari-console/default.nix
+++ b/pkgs/development/python-modules/napari-console/default.nix
@@ -2,10 +2,8 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  imageio,
   ipykernel,
   ipython,
-  napari-plugin-engine,
   pythonOlder,
   qtconsole,
   qtpy,
diff --git a/pkgs/development/python-modules/neoteroi-mkdocs/default.nix b/pkgs/development/python-modules/neoteroi-mkdocs/default.nix
index 66ae368c2b24..88e22c65c7bb 100644
--- a/pkgs/development/python-modules/neoteroi-mkdocs/default.nix
+++ b/pkgs/development/python-modules/neoteroi-mkdocs/default.nix
@@ -10,7 +10,6 @@
   jinja2,
   mkdocs,
   pytestCheckHook,
-  pythonImportsCheckHook,
   rich,
   setuptools,
 }:
diff --git a/pkgs/development/python-modules/nianet/default.nix b/pkgs/development/python-modules/nianet/default.nix
index 6a9761783838..84b83900d40a 100644
--- a/pkgs/development/python-modules/nianet/default.nix
+++ b/pkgs/development/python-modules/nianet/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  matplotlib,
   niapy,
   numpy,
   poetry-core,
diff --git a/pkgs/development/python-modules/nibe/default.nix b/pkgs/development/python-modules/nibe/default.nix
index 8a4a5fb69e3e..c08da4abe517 100644
--- a/pkgs/development/python-modules/nibe/default.nix
+++ b/pkgs/development/python-modules/nibe/default.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  aiohttp,
   aresponses,
   async-modbus,
   async-timeout,
diff --git a/pkgs/development/python-modules/nipype/default.nix b/pkgs/development/python-modules/nipype/default.nix
index 5ac5192eeb19..da8452a437ed 100644
--- a/pkgs/development/python-modules/nipype/default.nix
+++ b/pkgs/development/python-modules/nipype/default.nix
@@ -34,7 +34,6 @@
   which,
   bash,
   glibcLocales,
-  callPackage,
   # causes Python packaging conflict with any package requiring rdflib,
   # so use the unpatched rdflib by default (disables Nipype provenance tracking);
   # see https://github.com/nipy/nipype/issues/2888:
diff --git a/pkgs/development/python-modules/nmapthon2/default.nix b/pkgs/development/python-modules/nmapthon2/default.nix
index 8f2ade7951a5..0a518c29013c 100644
--- a/pkgs/development/python-modules/nmapthon2/default.nix
+++ b/pkgs/development/python-modules/nmapthon2/default.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  appdirs,
   buildPythonPackage,
   fetchFromGitHub,
   pytestCheckHook,
diff --git a/pkgs/development/python-modules/numba/default.nix b/pkgs/development/python-modules/numba/default.nix
index 4c79076be77f..27b34f6a3b26 100644
--- a/pkgs/development/python-modules/numba/default.nix
+++ b/pkgs/development/python-modules/numba/default.nix
@@ -14,7 +14,6 @@
   importlib-metadata,
   substituteAll,
   runCommand,
-  symlinkJoin,
   writers,
   numba,
 
diff --git a/pkgs/development/python-modules/ocrmypdf/default.nix b/pkgs/development/python-modules/ocrmypdf/default.nix
index 794b46f57e7e..7fd248266c63 100644
--- a/pkgs/development/python-modules/ocrmypdf/default.nix
+++ b/pkgs/development/python-modules/ocrmypdf/default.nix
@@ -6,7 +6,6 @@
   ghostscript,
   hypothesis,
   img2pdf,
-  importlib-resources,
   jbig2enc,
   packaging,
   pdfminer-six,
@@ -23,7 +22,6 @@
   setuptools-scm,
   substituteAll,
   tesseract,
-  tqdm,
   unpaper,
   installShellFiles,
 }:
diff --git a/pkgs/development/python-modules/oletools/default.nix b/pkgs/development/python-modules/oletools/default.nix
index f253c73d8899..0858e4bc7b90 100644
--- a/pkgs/development/python-modules/oletools/default.nix
+++ b/pkgs/development/python-modules/oletools/default.nix
@@ -10,7 +10,6 @@
   pyparsing,
   pytestCheckHook,
   pythonOlder,
-  setuptools,
 }:
 
 buildPythonPackage rec {
diff --git a/pkgs/development/python-modules/online-judge-api-client/default.nix b/pkgs/development/python-modules/online-judge-api-client/default.nix
index 964f6232303b..cc346e19231d 100644
--- a/pkgs/development/python-modules/online-judge-api-client/default.nix
+++ b/pkgs/development/python-modules/online-judge-api-client/default.nix
@@ -11,7 +11,6 @@
   markdown,
   python,
   requests,
-  substituteAll,
   toml,
 }:
 
diff --git a/pkgs/development/python-modules/opencensus-context/default.nix b/pkgs/development/python-modules/opencensus-context/default.nix
index 1cd1b16a14ab..1f3d568e27f3 100644
--- a/pkgs/development/python-modules/opencensus-context/default.nix
+++ b/pkgs/development/python-modules/opencensus-context/default.nix
@@ -2,7 +2,6 @@
   buildPythonPackage,
   fetchPypi,
   lib,
-  unittestCheckHook,
 }:
 
 buildPythonPackage rec {
diff --git a/pkgs/development/python-modules/opencensus/default.nix b/pkgs/development/python-modules/opencensus/default.nix
index dc52ff0d9180..d7d4ac6ddc0c 100644
--- a/pkgs/development/python-modules/opencensus/default.nix
+++ b/pkgs/development/python-modules/opencensus/default.nix
@@ -2,7 +2,6 @@
   buildPythonPackage,
   fetchPypi,
   lib,
-  unittestCheckHook,
   google-api-core,
   opencensus-context,
 }:
diff --git a/pkgs/development/python-modules/opentimestamps/default.nix b/pkgs/development/python-modules/opentimestamps/default.nix
index c7edcd84370d..5a9c412dcd54 100644
--- a/pkgs/development/python-modules/opentimestamps/default.nix
+++ b/pkgs/development/python-modules/opentimestamps/default.nix
@@ -3,7 +3,6 @@
   bitcoinlib,
   buildPythonPackage,
   fetchFromGitHub,
-  git,
   gitpython,
   pycryptodomex,
   pytestCheckHook,
diff --git a/pkgs/development/python-modules/packbits/default.nix b/pkgs/development/python-modules/packbits/default.nix
index acca93d0c57b..c47983b060f1 100644
--- a/pkgs/development/python-modules/packbits/default.nix
+++ b/pkgs/development/python-modules/packbits/default.nix
@@ -1,11 +1,6 @@
 {
-  stdenv,
   buildPythonPackage,
   fetchPypi,
-  pyparsing,
-  six,
-  pytest,
-  pretend,
   lib,
 }:
 
diff --git a/pkgs/development/python-modules/palace/default.nix b/pkgs/development/python-modules/palace/default.nix
index 43d7e9aa3333..8ea9f3b6d9fa 100644
--- a/pkgs/development/python-modules/palace/default.nix
+++ b/pkgs/development/python-modules/palace/default.nix
@@ -7,7 +7,6 @@
   cython_0,
   setuptools,
   alure2,
-  typing-extensions,
 }:
 
 buildPythonPackage rec {
diff --git a/pkgs/development/python-modules/papis/default.nix b/pkgs/development/python-modules/papis/default.nix
index 8f9dfbe49291..06c4f97cde5e 100644
--- a/pkgs/development/python-modules/papis/default.nix
+++ b/pkgs/development/python-modules/papis/default.nix
@@ -21,7 +21,6 @@
   pytestCheckHook,
   python-doi,
   python-slugify,
-  pythonAtLeast,
   pythonOlder,
   pyyaml,
   requests,
diff --git a/pkgs/development/python-modules/particle/default.nix b/pkgs/development/python-modules/particle/default.nix
index 49771e8728ea..f6052da1aec8 100644
--- a/pkgs/development/python-modules/particle/default.nix
+++ b/pkgs/development/python-modules/particle/default.nix
@@ -10,7 +10,6 @@
   pandas,
   pytestCheckHook,
   pythonOlder,
-  setuptools-scm,
   tabulate,
 }:
 
diff --git a/pkgs/development/python-modules/paste/default.nix b/pkgs/development/python-modules/paste/default.nix
index e4261359d59c..b7ac8fefb3a8 100644
--- a/pkgs/development/python-modules/paste/default.nix
+++ b/pkgs/development/python-modules/paste/default.nix
@@ -3,7 +3,6 @@
   buildPythonPackage,
   fetchFromGitHub,
   pytestCheckHook,
-  pythonAtLeast,
   pythonOlder,
   setuptools,
   six,
diff --git a/pkgs/development/python-modules/pathspec/default.nix b/pkgs/development/python-modules/pathspec/default.nix
index 4804cfa1c7aa..c340d74ac58a 100644
--- a/pkgs/development/python-modules/pathspec/default.nix
+++ b/pkgs/development/python-modules/pathspec/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   fetchPypi,
-  pythonOlder,
   flit-core,
   unittestCheckHook,
 
diff --git a/pkgs/development/python-modules/pc-ble-driver-py/default.nix b/pkgs/development/python-modules/pc-ble-driver-py/default.nix
index 8ba9c4b5deb1..7e56799e9e29 100644
--- a/pkgs/development/python-modules/pc-ble-driver-py/default.nix
+++ b/pkgs/development/python-modules/pc-ble-driver-py/default.nix
@@ -7,7 +7,6 @@
   fetchFromGitHub,
   git,
   pc-ble-driver,
-  pythonAtLeast,
   pythonOlder,
   scikit-build,
   setuptools,
diff --git a/pkgs/development/python-modules/pcapy-ng/default.nix b/pkgs/development/python-modules/pcapy-ng/default.nix
index 3e4ac41c1673..97313c157072 100644
--- a/pkgs/development/python-modules/pcapy-ng/default.nix
+++ b/pkgs/development/python-modules/pcapy-ng/default.nix
@@ -6,7 +6,6 @@
   libpcap,
   pkgconfig,
   pytestCheckHook,
-  python,
   pythonOlder,
 }:
 
diff --git a/pkgs/development/python-modules/pdm-pep517/default.nix b/pkgs/development/python-modules/pdm-pep517/default.nix
index 0e08e9bd8a83..f914b5b86ed9 100644
--- a/pkgs/development/python-modules/pdm-pep517/default.nix
+++ b/pkgs/development/python-modules/pdm-pep517/default.nix
@@ -1,7 +1,6 @@
 {
   lib,
   buildPythonPackage,
-  pythonOlder,
   fetchPypi,
   git,
   pytestCheckHook,
diff --git a/pkgs/development/python-modules/pgsanity/default.nix b/pkgs/development/python-modules/pgsanity/default.nix
index c0a4919f8a72..7f1c482977a3 100644
--- a/pkgs/development/python-modules/pgsanity/default.nix
+++ b/pkgs/development/python-modules/pgsanity/default.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  python,
   fetchPypi,
   buildPythonPackage,
   postgresql,
diff --git a/pkgs/development/python-modules/photutils/default.nix b/pkgs/development/python-modules/photutils/default.nix
index 5f7602990023..68c5148f7eb4 100644
--- a/pkgs/development/python-modules/photutils/default.nix
+++ b/pkgs/development/python-modules/photutils/default.nix
@@ -9,7 +9,6 @@
   gwcs,
   matplotlib,
   numpy,
-  photutils,
   pythonOlder,
   rasterio,
   scikit-image,
@@ -18,9 +17,7 @@
   setuptools-scm,
   setuptools,
   shapely,
-  tomli,
   tqdm,
-  python,
   wheel,
 }:
 
diff --git a/pkgs/development/python-modules/pluggy/default.nix b/pkgs/development/python-modules/pluggy/default.nix
index ff03c4a6a533..f2951a245e31 100644
--- a/pkgs/development/python-modules/pluggy/default.nix
+++ b/pkgs/development/python-modules/pluggy/default.nix
@@ -4,7 +4,6 @@
   fetchFromGitHub,
   setuptools-scm,
   pythonOlder,
-  importlib-metadata,
   callPackage,
 }:
 
diff --git a/pkgs/development/python-modules/plugp100/default.nix b/pkgs/development/python-modules/plugp100/default.nix
index b01229b2618a..6a79e5b30068 100644
--- a/pkgs/development/python-modules/plugp100/default.nix
+++ b/pkgs/development/python-modules/plugp100/default.nix
@@ -1,5 +1,4 @@
 {
-  pkgs,
   lib,
   buildPythonPackage,
   fetchFromGitHub,
diff --git a/pkgs/development/python-modules/polarizationsolver/default.nix b/pkgs/development/python-modules/polarizationsolver/default.nix
index be7bea5a634a..fc0afe375f46 100644
--- a/pkgs/development/python-modules/polarizationsolver/default.nix
+++ b/pkgs/development/python-modules/polarizationsolver/default.nix
@@ -2,7 +2,6 @@
   buildPythonPackage,
   lib,
   fetchFromGitLab,
-  python,
   numpy,
   scipy,
   periodictable,
diff --git a/pkgs/development/python-modules/preshed/default.nix b/pkgs/development/python-modules/preshed/default.nix
index d20e7eed1a78..1ca058038fbf 100644
--- a/pkgs/development/python-modules/preshed/default.nix
+++ b/pkgs/development/python-modules/preshed/default.nix
@@ -3,7 +3,6 @@
   buildPythonPackage,
   cymem,
   cython,
-  python,
   fetchPypi,
   murmurhash,
   pytestCheckHook,
diff --git a/pkgs/development/python-modules/protonvpn-nm-lib/default.nix b/pkgs/development/python-modules/protonvpn-nm-lib/default.nix
index a5067b1525cf..1f35c5aba5b6 100644
--- a/pkgs/development/python-modules/protonvpn-nm-lib/default.nix
+++ b/pkgs/development/python-modules/protonvpn-nm-lib/default.nix
@@ -17,7 +17,6 @@
   pkgs-systemd,
   python,
   xdg-utils,
-  makeWrapper,
 }:
 
 buildPythonPackage rec {
diff --git a/pkgs/development/python-modules/pushover-complete/default.nix b/pkgs/development/python-modules/pushover-complete/default.nix
index bd53166c58ff..e0da6ed66960 100644
--- a/pkgs/development/python-modules/pushover-complete/default.nix
+++ b/pkgs/development/python-modules/pushover-complete/default.nix
@@ -6,7 +6,6 @@
   requests,
   six,
   pytestCheckHook,
-  pythonOlder,
   requests-toolbelt,
   responses,
 }:
diff --git a/pkgs/development/python-modules/pychm/default.nix b/pkgs/development/python-modules/pychm/default.nix
index 6636f052b0a6..8b7c443d6684 100644
--- a/pkgs/development/python-modules/pychm/default.nix
+++ b/pkgs/development/python-modules/pychm/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   fetchPypi,
-  pythonOlder,
   chmlib,
 }:
 
diff --git a/pkgs/development/python-modules/pycyphal/default.nix b/pkgs/development/python-modules/pycyphal/default.nix
index 36d138b188cd..d1ccc9497678 100644
--- a/pkgs/development/python-modules/pycyphal/default.nix
+++ b/pkgs/development/python-modules/pycyphal/default.nix
@@ -11,7 +11,6 @@
   pyserial,
   pytestCheckHook,
   pytest-asyncio,
-  setuptools,
 }:
 
 buildPythonPackage rec {
diff --git a/pkgs/development/python-modules/pydantic/default.nix b/pkgs/development/python-modules/pydantic/default.nix
index f47c028ac54c..4644e7949062 100644
--- a/pkgs/development/python-modules/pydantic/default.nix
+++ b/pkgs/development/python-modules/pydantic/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  fetchpatch,
   pythonOlder,
 
   # build-system
diff --git a/pkgs/development/python-modules/pydigiham/default.nix b/pkgs/development/python-modules/pydigiham/default.nix
index bfa7ba32e07b..1bc5fd33e59e 100644
--- a/pkgs/development/python-modules/pydigiham/default.nix
+++ b/pkgs/development/python-modules/pydigiham/default.nix
@@ -4,7 +4,6 @@
   fetchFromGitHub,
   python,
   digiham,
-  csdr,
   pycsdr,
   codecserver,
 }:
diff --git a/pkgs/development/python-modules/pydot/default.nix b/pkgs/development/python-modules/pydot/default.nix
index 31f40e7750ff..3cad1aafe06c 100644
--- a/pkgs/development/python-modules/pydot/default.nix
+++ b/pkgs/development/python-modules/pydot/default.nix
@@ -4,7 +4,6 @@
   fetchPypi,
   substituteAll,
   graphviz,
-  python,
   pytestCheckHook,
   chardet,
   pythonOlder,
diff --git a/pkgs/development/python-modules/pygobject-stubs/default.nix b/pkgs/development/python-modules/pygobject-stubs/default.nix
index 38208b28ad30..d4a9b4f81036 100644
--- a/pkgs/development/python-modules/pygobject-stubs/default.nix
+++ b/pkgs/development/python-modules/pygobject-stubs/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  pygobject3,
   pythonOlder,
   setuptools,
 }:
diff --git a/pkgs/development/python-modules/pylibjpeg/default.nix b/pkgs/development/python-modules/pylibjpeg/default.nix
index 1442821ff216..155b3f1fe8c0 100644
--- a/pkgs/development/python-modules/pylibjpeg/default.nix
+++ b/pkgs/development/python-modules/pylibjpeg/default.nix
@@ -5,7 +5,6 @@
   pythonOlder,
   pytestCheckHook,
   flit-core,
-  setuptools,
   numpy,
   pydicom,
   pylibjpeg-data,
diff --git a/pkgs/development/python-modules/pyliblo/default.nix b/pkgs/development/python-modules/pyliblo/default.nix
index 9a6a3680d2bb..7caead892995 100644
--- a/pkgs/development/python-modules/pyliblo/default.nix
+++ b/pkgs/development/python-modules/pyliblo/default.nix
@@ -3,7 +3,6 @@
   buildPythonPackage,
   fetchurl,
   isPyPy,
-  pythonAtLeast,
   liblo,
   cython_0,
 }:
diff --git a/pkgs/development/python-modules/pylnk3/default.nix b/pkgs/development/python-modules/pylnk3/default.nix
index 4bcb8547bd0d..d6617e81798f 100644
--- a/pkgs/development/python-modules/pylnk3/default.nix
+++ b/pkgs/development/python-modules/pylnk3/default.nix
@@ -3,7 +3,6 @@
   buildPythonPackage,
   fetchPypi,
   pytest,
-  twine,
   invoke,
   pythonOlder,
 }:
diff --git a/pkgs/development/python-modules/pymatgen/default.nix b/pkgs/development/python-modules/pymatgen/default.nix
index 9dbe207603e3..005a65b63169 100644
--- a/pkgs/development/python-modules/pymatgen/default.nix
+++ b/pkgs/development/python-modules/pymatgen/default.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  stdenv,
   ase,
   buildPythonPackage,
   cython,
diff --git a/pkgs/development/python-modules/pymoo/default.nix b/pkgs/development/python-modules/pymoo/default.nix
index eaaec885e53f..b6476c9fe45e 100644
--- a/pkgs/development/python-modules/pymoo/default.nix
+++ b/pkgs/development/python-modules/pymoo/default.nix
@@ -15,7 +15,6 @@
   notebook,
   numba,
   numpy,
-  pandas,
   scipy,
 }:
 
diff --git a/pkgs/development/python-modules/pyogg/default.nix b/pkgs/development/python-modules/pyogg/default.nix
index ba6d5dbb0c58..62e5509d2e44 100644
--- a/pkgs/development/python-modules/pyogg/default.nix
+++ b/pkgs/development/python-modules/pyogg/default.nix
@@ -9,7 +9,6 @@
   libopus,
   opusfile,
   substituteAll,
-  python,
 }:
 
 buildPythonPackage rec {
diff --git a/pkgs/development/python-modules/pyotgw/default.nix b/pkgs/development/python-modules/pyotgw/default.nix
index 0283116b2160..03a07846b89b 100644
--- a/pkgs/development/python-modules/pyotgw/default.nix
+++ b/pkgs/development/python-modules/pyotgw/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  pyserial-asyncio,
   pyserial-asyncio-fast,
   pytest-asyncio,
   pytestCheckHook,
diff --git a/pkgs/development/python-modules/pyparted/default.nix b/pkgs/development/python-modules/pyparted/default.nix
index 9c02f6eb3179..ebdd762b6d06 100644
--- a/pkgs/development/python-modules/pyparted/default.nix
+++ b/pkgs/development/python-modules/pyparted/default.nix
@@ -5,7 +5,6 @@
   buildPythonPackage,
   isPyPy,
   pkgs,
-  python,
   six,
   pytestCheckHook,
 }:
diff --git a/pkgs/development/python-modules/pypemicro/default.nix b/pkgs/development/python-modules/pypemicro/default.nix
index 7f51691529e9..42c783a6e4c2 100644
--- a/pkgs/development/python-modules/pypemicro/default.nix
+++ b/pkgs/development/python-modules/pypemicro/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   fetchPypi,
-  autoPatchelfHook,
 }:
 
 buildPythonPackage rec {
diff --git a/pkgs/development/python-modules/pyproject-api/default.nix b/pkgs/development/python-modules/pyproject-api/default.nix
index 160e13b48db0..913328722947 100644
--- a/pkgs/development/python-modules/pyproject-api/default.nix
+++ b/pkgs/development/python-modules/pyproject-api/default.nix
@@ -10,7 +10,6 @@
 
   # runtime
   packaging,
-  toml,
   tomli,
 
   # docs
diff --git a/pkgs/development/python-modules/pyproject-metadata/default.nix b/pkgs/development/python-modules/pyproject-metadata/default.nix
index 33adc83c67b8..1a51a0b8f8cd 100644
--- a/pkgs/development/python-modules/pyproject-metadata/default.nix
+++ b/pkgs/development/python-modules/pyproject-metadata/default.nix
@@ -6,9 +6,7 @@
   packaging,
   pytestCheckHook,
   pythonOlder,
-  setuptools,
   tomli,
-  wheel,
 }:
 
 buildPythonPackage rec {
diff --git a/pkgs/development/python-modules/pyqt/5.x.nix b/pkgs/development/python-modules/pyqt/5.x.nix
index 376c028170cc..e947ad34b134 100644
--- a/pkgs/development/python-modules/pyqt/5.x.nix
+++ b/pkgs/development/python-modules/pyqt/5.x.nix
@@ -22,7 +22,6 @@
   withSerialPort ? false,
   withTools ? false,
   pkgsBuildTarget,
-  buildPackages,
   dbusSupport ? !stdenv.isDarwin,
 }:
 
diff --git a/pkgs/development/python-modules/pyqtwebengine/default.nix b/pkgs/development/python-modules/pyqtwebengine/default.nix
index e8b1da7fdc87..263ccf81dfe9 100644
--- a/pkgs/development/python-modules/pyqtwebengine/default.nix
+++ b/pkgs/development/python-modules/pyqtwebengine/default.nix
@@ -12,7 +12,6 @@
   qtdeclarative,
   wrapQtAppsHook,
   darwin,
-  buildPackages,
 }:
 
 let
diff --git a/pkgs/development/python-modules/pyqwikswitch/default.nix b/pkgs/development/python-modules/pyqwikswitch/default.nix
index fd6daf7d38e1..5ccd23833092 100644
--- a/pkgs/development/python-modules/pyqwikswitch/default.nix
+++ b/pkgs/development/python-modules/pyqwikswitch/default.nix
@@ -4,7 +4,6 @@
   fetchPypi,
   attrs,
   requests,
-  python,
 }:
 
 buildPythonPackage rec {
diff --git a/pkgs/development/python-modules/pyrr/default.nix b/pkgs/development/python-modules/pyrr/default.nix
index d939061018ba..a4f709f2dfb2 100644
--- a/pkgs/development/python-modules/pyrr/default.nix
+++ b/pkgs/development/python-modules/pyrr/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  setuptools,
   multipledispatch,
   numpy,
 }:
diff --git a/pkgs/development/python-modules/pyside2/default.nix b/pkgs/development/python-modules/pyside2/default.nix
index c622d13b7414..99b0bdad76e3 100644
--- a/pkgs/development/python-modules/pyside2/default.nix
+++ b/pkgs/development/python-modules/pyside2/default.nix
@@ -1,7 +1,5 @@
 {
   python,
-  pythonAtLeast,
-  disabledIf,
   fetchurl,
   lib,
   stdenv,
diff --git a/pkgs/development/python-modules/pysigma-backend-qradar/default.nix b/pkgs/development/python-modules/pysigma-backend-qradar/default.nix
index d0ec8be3b48e..c88fb3e2befd 100644
--- a/pkgs/development/python-modules/pysigma-backend-qradar/default.nix
+++ b/pkgs/development/python-modules/pysigma-backend-qradar/default.nix
@@ -7,7 +7,6 @@
   pysigma-pipeline-sysmon,
   pytestCheckHook,
   pythonOlder,
-  requests,
 }:
 
 buildPythonPackage rec {
diff --git a/pkgs/development/python-modules/pysim/default.nix b/pkgs/development/python-modules/pysim/default.nix
index ee828c0f7118..99563f726096 100644
--- a/pkgs/development/python-modules/pysim/default.nix
+++ b/pkgs/development/python-modules/pysim/default.nix
@@ -4,7 +4,6 @@
   fetchFromGitHub,
   setuptools,
   pytestCheckHook,
-  pytest-asyncio,
   colorlog,
   smpp-pdu,
   pyscard,
diff --git a/pkgs/development/python-modules/pyspf/default.nix b/pkgs/development/python-modules/pyspf/default.nix
index 4a8582409ced..8e69a942665f 100644
--- a/pkgs/development/python-modules/pyspf/default.nix
+++ b/pkgs/development/python-modules/pyspf/default.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  python,
   buildPythonPackage,
   fetchFromGitHub,
   pydns,
diff --git a/pkgs/development/python-modules/pysvn/default.nix b/pkgs/development/python-modules/pysvn/default.nix
index 53b57ee57d9f..3df9edb39f9c 100644
--- a/pkgs/development/python-modules/pysvn/default.nix
+++ b/pkgs/development/python-modules/pysvn/default.nix
@@ -2,9 +2,7 @@
   stdenv,
   lib,
   buildPythonPackage,
-  pythonAtLeast,
   fetchurl,
-  isPy3k,
   python,
   apr,
   aprutil,
diff --git a/pkgs/development/python-modules/pytest-regressions/default.nix b/pkgs/development/python-modules/pytest-regressions/default.nix
index 9c109021be28..c9637e9843cb 100644
--- a/pkgs/development/python-modules/pytest-regressions/default.nix
+++ b/pkgs/development/python-modules/pytest-regressions/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   fetchPypi,
-  pythonAtLeast,
   pythonOlder,
   matplotlib,
   numpy,
diff --git a/pkgs/development/python-modules/pytest-services/default.nix b/pkgs/development/python-modules/pytest-services/default.nix
index d4ae297d0a1f..969b33dafcdb 100644
--- a/pkgs/development/python-modules/pytest-services/default.nix
+++ b/pkgs/development/python-modules/pytest-services/default.nix
@@ -9,7 +9,6 @@
   pytestCheckHook,
   pythonOlder,
   requests,
-  setuptools,
   setuptools-scm,
   toml,
   mysqlclient,
diff --git a/pkgs/development/python-modules/pytest-socket/default.nix b/pkgs/development/python-modules/pytest-socket/default.nix
index 6dc518f1182e..c4350d412a3b 100644
--- a/pkgs/development/python-modules/pytest-socket/default.nix
+++ b/pkgs/development/python-modules/pytest-socket/default.nix
@@ -5,7 +5,6 @@
   poetry-core,
   pytest,
   pythonOlder,
-  setuptoolsBuildHook,
 }:
 
 buildPythonPackage rec {
diff --git a/pkgs/development/python-modules/pytest-testmon/default.nix b/pkgs/development/python-modules/pytest-testmon/default.nix
index 6080586d6ec4..7fdf801dd110 100644
--- a/pkgs/development/python-modules/pytest-testmon/default.nix
+++ b/pkgs/development/python-modules/pytest-testmon/default.nix
@@ -3,7 +3,6 @@
   buildPythonPackage,
   coverage,
   fetchFromGitHub,
-  poetry-core,
   pytest,
   pythonOlder,
   setuptools,
diff --git a/pkgs/development/python-modules/python-apt/default.nix b/pkgs/development/python-modules/python-apt/default.nix
index 2bf53c80cfc2..fbb7933595ce 100644
--- a/pkgs/development/python-modules/python-apt/default.nix
+++ b/pkgs/development/python-modules/python-apt/default.nix
@@ -3,7 +3,6 @@
   apt,
   buildPythonPackage,
   fetchFromGitLab,
-  python,
   setuptools,
 }:
 
diff --git a/pkgs/development/python-modules/python-box/default.nix b/pkgs/development/python-modules/python-box/default.nix
index 7d1e2c47c901..97885c27a952 100644
--- a/pkgs/development/python-modules/python-box/default.nix
+++ b/pkgs/development/python-modules/python-box/default.nix
@@ -4,7 +4,6 @@
   cython,
   fetchFromGitHub,
   msgpack,
-  poetry-core,
   pytestCheckHook,
   pythonOlder,
   pyyaml,
diff --git a/pkgs/development/python-modules/python-crfsuite/default.nix b/pkgs/development/python-modules/python-crfsuite/default.nix
index 834bfa60a0f0..5debefcbb397 100644
--- a/pkgs/development/python-modules/python-crfsuite/default.nix
+++ b/pkgs/development/python-modules/python-crfsuite/default.nix
@@ -3,7 +3,6 @@
   buildPythonPackage,
   fetchPypi,
   pytestCheckHook,
-  pythonAtLeast,
 }:
 
 buildPythonPackage rec {
diff --git a/pkgs/development/python-modules/python-djvulibre/default.nix b/pkgs/development/python-modules/python-djvulibre/default.nix
index de74e70eb79b..ce454d057abc 100644
--- a/pkgs/development/python-modules/python-djvulibre/default.nix
+++ b/pkgs/development/python-modules/python-djvulibre/default.nix
@@ -7,7 +7,6 @@
   ghostscript_headless,
   packaging,
   pkg-config,
-  requests,
   setuptools,
   unittestCheckHook,
   wheel,
diff --git a/pkgs/development/python-modules/python-lsp-server/default.nix b/pkgs/development/python-modules/python-lsp-server/default.nix
index daa39455f8ab..927f26b3201e 100644
--- a/pkgs/development/python-modules/python-lsp-server/default.nix
+++ b/pkgs/development/python-modules/python-lsp-server/default.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  stdenv,
   autopep8,
   buildPythonPackage,
   docstring-to-markdown,
diff --git a/pkgs/development/python-modules/python-xapp/default.nix b/pkgs/development/python-modules/python-xapp/default.nix
index 07e20921736a..9abed704189a 100644
--- a/pkgs/development/python-modules/python-xapp/default.nix
+++ b/pkgs/development/python-modules/python-xapp/default.nix
@@ -2,7 +2,6 @@
   lib,
   fetchFromGitHub,
   buildPythonPackage,
-  python,
   meson,
   ninja,
   psutil,
diff --git a/pkgs/development/python-modules/python-xmp-toolkit/default.nix b/pkgs/development/python-modules/python-xmp-toolkit/default.nix
index 612194ae7536..edcb3e0047e7 100644
--- a/pkgs/development/python-modules/python-xmp-toolkit/default.nix
+++ b/pkgs/development/python-modules/python-xmp-toolkit/default.nix
@@ -2,7 +2,6 @@
   buildPythonPackage,
   exempi,
   fetchFromGitHub,
-  mock,
   pytz,
   lib,
   stdenv,
diff --git a/pkgs/development/python-modules/pytlv/default.nix b/pkgs/development/python-modules/pytlv/default.nix
index 2960c12e95a8..05e002a412c1 100644
--- a/pkgs/development/python-modules/pytlv/default.nix
+++ b/pkgs/development/python-modules/pytlv/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   fetchPypi,
-  poetry-core,
   setuptools,
 }:
 
diff --git a/pkgs/development/python-modules/pyunifiprotect/default.nix b/pkgs/development/python-modules/pyunifiprotect/default.nix
index da08bf339be7..bfbd39ce5cc4 100644
--- a/pkgs/development/python-modules/pyunifiprotect/default.nix
+++ b/pkgs/development/python-modules/pyunifiprotect/default.nix
@@ -15,7 +15,6 @@
   packaging,
   pillow,
   platformdirs,
-  poetry-core,
   py,
   pydantic,
   pyjwt,
diff --git a/pkgs/development/python-modules/quantulum3/default.nix b/pkgs/development/python-modules/quantulum3/default.nix
index 889b15a79c17..685145d941ea 100644
--- a/pkgs/development/python-modules/quantulum3/default.nix
+++ b/pkgs/development/python-modules/quantulum3/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   pythonOlder,
-  pythonAtLeast,
   fetchFromGitHub,
   # build inputs
   inflect,
diff --git a/pkgs/development/python-modules/quantum-gateway/default.nix b/pkgs/development/python-modules/quantum-gateway/default.nix
index 6b498ae2272d..e39b66b42ae6 100644
--- a/pkgs/development/python-modules/quantum-gateway/default.nix
+++ b/pkgs/development/python-modules/quantum-gateway/default.nix
@@ -7,7 +7,6 @@
   pythonOlder,
   requests,
   requests-mock,
-  setuptools-scm,
   urllib3,
 }:
 
diff --git a/pkgs/development/python-modules/querystring-parser/default.nix b/pkgs/development/python-modules/querystring-parser/default.nix
index 0e104dd1fdde..61763323bc23 100644
--- a/pkgs/development/python-modules/querystring-parser/default.nix
+++ b/pkgs/development/python-modules/querystring-parser/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   fetchPypi,
-  python,
   pythonOlder,
   setuptools,
   six,
diff --git a/pkgs/development/python-modules/readme-renderer/default.nix b/pkgs/development/python-modules/readme-renderer/default.nix
index 2e927f5473dc..2ffce823140c 100644
--- a/pkgs/development/python-modules/readme-renderer/default.nix
+++ b/pkgs/development/python-modules/readme-renderer/default.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  bleach,
   buildPythonPackage,
   cmarkgfm,
   docutils,
diff --git a/pkgs/development/python-modules/remotezip/default.nix b/pkgs/development/python-modules/remotezip/default.nix
index 473ea7762355..a362f99324aa 100644
--- a/pkgs/development/python-modules/remotezip/default.nix
+++ b/pkgs/development/python-modules/remotezip/default.nix
@@ -4,7 +4,6 @@
   fetchFromGitHub,
   setuptools,
   requests,
-  tabulate,
   pytestCheckHook,
   requests-mock,
 }:
diff --git a/pkgs/development/python-modules/reptor/default.nix b/pkgs/development/python-modules/reptor/default.nix
index 2bd4a8112233..4c50f0faf6c9 100644
--- a/pkgs/development/python-modules/reptor/default.nix
+++ b/pkgs/development/python-modules/reptor/default.nix
@@ -13,11 +13,9 @@
   markdown-it-py,
   mdurl,
   pygments,
-  pytest,
   pytestCheckHook,
   pythonOlder,
   pyyaml,
-  reptor,
   requests,
   rich,
   setuptools,
diff --git a/pkgs/development/python-modules/requests-aws4auth/default.nix b/pkgs/development/python-modules/requests-aws4auth/default.nix
index 670c50c51a2a..09b8541995e4 100644
--- a/pkgs/development/python-modules/requests-aws4auth/default.nix
+++ b/pkgs/development/python-modules/requests-aws4auth/default.nix
@@ -4,7 +4,6 @@
   fetchFromGitHub,
   httpx,
   pytestCheckHook,
-  python,
   pythonOlder,
   requests,
   six,
diff --git a/pkgs/development/python-modules/requests-hawk/default.nix b/pkgs/development/python-modules/requests-hawk/default.nix
index 5e96bd5f2dba..24370891b5dd 100644
--- a/pkgs/development/python-modules/requests-hawk/default.nix
+++ b/pkgs/development/python-modules/requests-hawk/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   fetchPypi,
-  python,
   mohawk,
   requests,
 }:
diff --git a/pkgs/development/python-modules/rich-click/default.nix b/pkgs/development/python-modules/rich-click/default.nix
index 728be4b0ce0a..0b6d57325b35 100644
--- a/pkgs/development/python-modules/rich-click/default.nix
+++ b/pkgs/development/python-modules/rich-click/default.nix
@@ -6,7 +6,6 @@
   pythonOlder,
   rich,
   setuptools,
-  typer,
   typing-extensions,
 }:
 
diff --git a/pkgs/development/python-modules/riscof/default.nix b/pkgs/development/python-modules/riscof/default.nix
index af2879b0e2e5..8debd6ea4657 100644
--- a/pkgs/development/python-modules/riscof/default.nix
+++ b/pkgs/development/python-modules/riscof/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  git,
   jinja2,
   pythonOlder,
   riscv-config,
diff --git a/pkgs/development/python-modules/rouge-score/default.nix b/pkgs/development/python-modules/rouge-score/default.nix
index a3bd05b8a5c0..a63d958bdafe 100644
--- a/pkgs/development/python-modules/rouge-score/default.nix
+++ b/pkgs/development/python-modules/rouge-score/default.nix
@@ -2,7 +2,6 @@
   lib,
   fetchPypi,
   fetchFromGitHub,
-  python,
   buildPythonPackage,
   absl-py,
   nltk,
diff --git a/pkgs/development/python-modules/ruff-api/default.nix b/pkgs/development/python-modules/ruff-api/default.nix
index 296006018edb..76449efee17d 100644
--- a/pkgs/development/python-modules/ruff-api/default.nix
+++ b/pkgs/development/python-modules/ruff-api/default.nix
@@ -9,8 +9,6 @@
   pythonOlder,
   rustc,
   rustPlatform,
-  ufmt,
-  usort,
 }:
 
 buildPythonPackage rec {
diff --git a/pkgs/development/python-modules/sensor-state-data/default.nix b/pkgs/development/python-modules/sensor-state-data/default.nix
index ece4555cc3f4..5f76694f3cbe 100644
--- a/pkgs/development/python-modules/sensor-state-data/default.nix
+++ b/pkgs/development/python-modules/sensor-state-data/default.nix
@@ -2,11 +2,9 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  home-assistant-bluetooth,
   poetry-core,
   pytestCheckHook,
   pythonOlder,
-  sensor-state-data,
 }:
 
 buildPythonPackage rec {
diff --git a/pkgs/development/python-modules/sip/default.nix b/pkgs/development/python-modules/sip/default.nix
index 38e604de874f..8a398654b08c 100644
--- a/pkgs/development/python-modules/sip/default.nix
+++ b/pkgs/development/python-modules/sip/default.nix
@@ -5,8 +5,6 @@
   pythonOlder,
   setuptools,
   packaging,
-  ply,
-  toml,
   tomli,
 
   # tests
diff --git a/pkgs/development/python-modules/sjcl/default.nix b/pkgs/development/python-modules/sjcl/default.nix
index cca5d21cec0b..ba519e78e952 100644
--- a/pkgs/development/python-modules/sjcl/default.nix
+++ b/pkgs/development/python-modules/sjcl/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  pythonOlder,
   pycryptodome,
   unittestCheckHook,
 }:
diff --git a/pkgs/development/python-modules/skorch/default.nix b/pkgs/development/python-modules/skorch/default.nix
index 413e0cfb563e..28a8f1771f4e 100644
--- a/pkgs/development/python-modules/skorch/default.nix
+++ b/pkgs/development/python-modules/skorch/default.nix
@@ -3,7 +3,6 @@
   stdenv,
   buildPythonPackage,
   fetchPypi,
-  fetchpatch,
   pythonOlder,
   numpy,
   scikit-learn,
diff --git a/pkgs/development/python-modules/slack-bolt/default.nix b/pkgs/development/python-modules/slack-bolt/default.nix
index d4f5eb2af44d..7eeb546c5d5d 100644
--- a/pkgs/development/python-modules/slack-bolt/default.nix
+++ b/pkgs/development/python-modules/slack-bolt/default.nix
@@ -15,7 +15,6 @@
   flask-sockets,
   gunicorn,
   moto,
-  numpy,
   pyramid,
   pytest-asyncio,
   pytestCheckHook,
diff --git a/pkgs/development/python-modules/smpp-pdu/default.nix b/pkgs/development/python-modules/smpp-pdu/default.nix
index f42c8dd217a3..a515b5371627 100644
--- a/pkgs/development/python-modules/smpp-pdu/default.nix
+++ b/pkgs/development/python-modules/smpp-pdu/default.nix
@@ -2,11 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  poetry-core,
-  pydantic,
-  requests,
   pytestCheckHook,
-  pytest-asyncio,
   setuptools,
 }:
 
diff --git a/pkgs/development/python-modules/snakemake-interface-storage-plugins/default.nix b/pkgs/development/python-modules/snakemake-interface-storage-plugins/default.nix
index c16bc8c76640..26646c5af213 100644
--- a/pkgs/development/python-modules/snakemake-interface-storage-plugins/default.nix
+++ b/pkgs/development/python-modules/snakemake-interface-storage-plugins/default.nix
@@ -7,7 +7,6 @@
   snakemake-interface-common,
   throttler,
   wrapt,
-  snakemake,
 }:
 
 buildPythonPackage rec {
diff --git a/pkgs/development/python-modules/socksio/default.nix b/pkgs/development/python-modules/socksio/default.nix
index 02de4ab9cd6e..decae7430fa2 100644
--- a/pkgs/development/python-modules/socksio/default.nix
+++ b/pkgs/development/python-modules/socksio/default.nix
@@ -3,7 +3,6 @@
   buildPythonPackage,
   fetchpatch,
   fetchPypi,
-  pythonAtLeast,
   flit-core,
   pytestCheckHook,
 }:
diff --git a/pkgs/development/python-modules/soupsieve/default.nix b/pkgs/development/python-modules/soupsieve/default.nix
index afdc32ac1aa8..b5583765da31 100644
--- a/pkgs/development/python-modules/soupsieve/default.nix
+++ b/pkgs/development/python-modules/soupsieve/default.nix
@@ -3,7 +3,6 @@
   buildPythonPackage,
   fetchPypi,
   hatchling,
-  isPy3k,
 }:
 
 buildPythonPackage rec {
diff --git a/pkgs/development/python-modules/spacy-loggers/default.nix b/pkgs/development/python-modules/spacy-loggers/default.nix
index 85201465bb4a..8ac6396cf0ab 100644
--- a/pkgs/development/python-modules/spacy-loggers/default.nix
+++ b/pkgs/development/python-modules/spacy-loggers/default.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  callPackage,
   fetchPypi,
   buildPythonPackage,
   wandb,
diff --git a/pkgs/development/python-modules/spacy/default.nix b/pkgs/development/python-modules/spacy/default.nix
index 171a9ddb607d..9842e22c92d9 100644
--- a/pkgs/development/python-modules/spacy/default.nix
+++ b/pkgs/development/python-modules/spacy/default.nix
@@ -20,7 +20,6 @@
   preshed,
   pydantic,
   pytestCheckHook,
-  python,
   pythonOlder,
   requests,
   setuptools,
diff --git a/pkgs/development/python-modules/speg/default.nix b/pkgs/development/python-modules/speg/default.nix
index d47382a5c213..1ec6bc84493d 100644
--- a/pkgs/development/python-modules/speg/default.nix
+++ b/pkgs/development/python-modules/speg/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   fetchPypi,
-  speg,
 }:
 
 buildPythonPackage rec {
diff --git a/pkgs/development/python-modules/sphinxcontrib-ditaa/default.nix b/pkgs/development/python-modules/sphinxcontrib-ditaa/default.nix
index db263eab0f5b..18554a01e18e 100644
--- a/pkgs/development/python-modules/sphinxcontrib-ditaa/default.nix
+++ b/pkgs/development/python-modules/sphinxcontrib-ditaa/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   fetchPypi,
-  unittestCheckHook,
   setuptools,
   sphinx,
   ditaa,
diff --git a/pkgs/development/python-modules/sphinxcontrib-programoutput/default.nix b/pkgs/development/python-modules/sphinxcontrib-programoutput/default.nix
index 6da63b666125..6a455531ab0d 100644
--- a/pkgs/development/python-modules/sphinxcontrib-programoutput/default.nix
+++ b/pkgs/development/python-modules/sphinxcontrib-programoutput/default.nix
@@ -3,7 +3,6 @@
   buildPythonPackage,
   fetchPypi,
   sphinx,
-  sphinxcontrib-serializinghtml,
 }:
 
 buildPythonPackage rec {
diff --git a/pkgs/development/python-modules/sphinxcontrib-wavedrom/default.nix b/pkgs/development/python-modules/sphinxcontrib-wavedrom/default.nix
index 45cf5dda26cf..3f56d44878e6 100644
--- a/pkgs/development/python-modules/sphinxcontrib-wavedrom/default.nix
+++ b/pkgs/development/python-modules/sphinxcontrib-wavedrom/default.nix
@@ -1,7 +1,6 @@
 {
   lib,
   buildPythonPackage,
-  pythonOlder,
   fetchPypi,
   setuptools-scm,
   sphinx,
diff --git a/pkgs/development/python-modules/spotipy/default.nix b/pkgs/development/python-modules/spotipy/default.nix
index e86ea75eb4ce..00017c340881 100644
--- a/pkgs/development/python-modules/spotipy/default.nix
+++ b/pkgs/development/python-modules/spotipy/default.nix
@@ -5,7 +5,6 @@
   pythonOlder,
   redis,
   requests,
-  six,
   urllib3,
 }:
 
diff --git a/pkgs/development/python-modules/sqlalchemy-jsonfield/default.nix b/pkgs/development/python-modules/sqlalchemy-jsonfield/default.nix
index edcb8dff3bb9..e03c86a80a59 100644
--- a/pkgs/development/python-modules/sqlalchemy-jsonfield/default.nix
+++ b/pkgs/development/python-modules/sqlalchemy-jsonfield/default.nix
@@ -5,7 +5,6 @@
   sqlalchemy,
   setuptools-scm,
   setuptools,
-  sphinx,
   pytestCheckHook,
   pytest-sugar,
   pymysql,
diff --git a/pkgs/development/python-modules/sqltrie/default.nix b/pkgs/development/python-modules/sqltrie/default.nix
index c87c7442761f..685a4855824c 100644
--- a/pkgs/development/python-modules/sqltrie/default.nix
+++ b/pkgs/development/python-modules/sqltrie/default.nix
@@ -6,7 +6,6 @@
   pythonOlder,
   pygtrie,
   orjson,
-  python,
   setuptools-scm,
 }:
 
diff --git a/pkgs/development/python-modules/succulent/default.nix b/pkgs/development/python-modules/succulent/default.nix
index f039a30d522a..853beb6af139 100644
--- a/pkgs/development/python-modules/succulent/default.nix
+++ b/pkgs/development/python-modules/succulent/default.nix
@@ -9,7 +9,6 @@
   poetry-core,
   pytestCheckHook,
   pythonOlder,
-  toml-adapt,
   xmltodict,
 }:
 
diff --git a/pkgs/development/python-modules/supervise-api/default.nix b/pkgs/development/python-modules/supervise-api/default.nix
index 9ef2083eb0ce..841663678e56 100644
--- a/pkgs/development/python-modules/supervise-api/default.nix
+++ b/pkgs/development/python-modules/supervise-api/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   fetchPypi,
-  substituteAll,
   supervise,
   setuptools,
   pytestCheckHook,
diff --git a/pkgs/development/python-modules/tensorflow/bin.nix b/pkgs/development/python-modules/tensorflow/bin.nix
index 210f0a847e27..bb476a724052 100644
--- a/pkgs/development/python-modules/tensorflow/bin.nix
+++ b/pkgs/development/python-modules/tensorflow/bin.nix
@@ -4,7 +4,6 @@
   fetchurl,
   buildPythonPackage,
   isPy3k,
-  pythonOlder,
   pythonAtLeast,
   astor,
   gast,
diff --git a/pkgs/development/python-modules/tesla-wall-connector/default.nix b/pkgs/development/python-modules/tesla-wall-connector/default.nix
index e3da4c482f9e..cc5907be5b37 100644
--- a/pkgs/development/python-modules/tesla-wall-connector/default.nix
+++ b/pkgs/development/python-modules/tesla-wall-connector/default.nix
@@ -1,7 +1,6 @@
 {
   lib,
   aiohttp,
-  aioresponses,
   aresponses,
   backoff,
   buildPythonPackage,
diff --git a/pkgs/development/python-modules/timing-asgi/default.nix b/pkgs/development/python-modules/timing-asgi/default.nix
index 30798baa5ba1..c67885f69260 100644
--- a/pkgs/development/python-modules/timing-asgi/default.nix
+++ b/pkgs/development/python-modules/timing-asgi/default.nix
@@ -3,7 +3,6 @@
   buildPythonPackage,
   fetchFromGitHub,
   poetry-core,
-  asynctest,
   pytestCheckHook,
 }:
 
diff --git a/pkgs/development/python-modules/tomli-w/default.nix b/pkgs/development/python-modules/tomli-w/default.nix
index c864dfe14265..3741f4e2881e 100644
--- a/pkgs/development/python-modules/tomli-w/default.nix
+++ b/pkgs/development/python-modules/tomli-w/default.nix
@@ -1,7 +1,6 @@
 {
   lib,
   buildPythonPackage,
-  callPackage,
   fetchFromGitHub,
   flit-core,
 }:
diff --git a/pkgs/development/python-modules/tomli/default.nix b/pkgs/development/python-modules/tomli/default.nix
index 74a9f78b2e4b..20ae66d60fcd 100644
--- a/pkgs/development/python-modules/tomli/default.nix
+++ b/pkgs/development/python-modules/tomli/default.nix
@@ -1,7 +1,6 @@
 {
   lib,
   buildPythonPackage,
-  callPackage,
   fetchFromGitHub,
   flit-core,
   unittestCheckHook,
diff --git a/pkgs/development/python-modules/torch/bin.nix b/pkgs/development/python-modules/torch/bin.nix
index 2569dffad6a8..a10be3732efa 100644
--- a/pkgs/development/python-modules/torch/bin.nix
+++ b/pkgs/development/python-modules/torch/bin.nix
@@ -16,7 +16,6 @@
   pyyaml,
   requests,
   setuptools,
-  torch-bin,
   typing-extensions,
   sympy,
   jinja2,
diff --git a/pkgs/development/python-modules/torch/default.nix b/pkgs/development/python-modules/torch/default.nix
index ee7015abd8e6..088f5f1d2790 100644
--- a/pkgs/development/python-modules/torch/default.nix
+++ b/pkgs/development/python-modules/torch/default.nix
@@ -26,7 +26,6 @@
 
   # tests.cudaAvailable:
   callPackage,
-  torchWithCuda,
 
   # Native build inputs
   cmake,
diff --git a/pkgs/development/python-modules/tox/default.nix b/pkgs/development/python-modules/tox/default.nix
index fb4da0132f1d..4c358cce9012 100644
--- a/pkgs/development/python-modules/tox/default.nix
+++ b/pkgs/development/python-modules/tox/default.nix
@@ -8,7 +8,6 @@
   py,
   six,
   virtualenv,
-  setuptools-scm,
   toml,
   tomli,
   filelock,
diff --git a/pkgs/development/python-modules/tpm2-pytss/default.nix b/pkgs/development/python-modules/tpm2-pytss/default.nix
index 02494a535bfd..44e1b68a257c 100644
--- a/pkgs/development/python-modules/tpm2-pytss/default.nix
+++ b/pkgs/development/python-modules/tpm2-pytss/default.nix
@@ -1,7 +1,6 @@
 {
   lib,
   stdenv,
-  fetchurl,
   substituteAll,
   buildPythonPackage,
   fetchPypi,
@@ -11,9 +10,7 @@
   cryptography,
   pkgconfig, # see nativeBuildInputs
   pkg-config, # see nativeBuildInputs
-  pycparser,
   pytestCheckHook,
-  python,
   pyyaml,
   setuptools-scm,
   tpm2-tss,
diff --git a/pkgs/development/python-modules/transitions/default.nix b/pkgs/development/python-modules/transitions/default.nix
index 0f7310ca5c1f..6e18160f1a9c 100644
--- a/pkgs/development/python-modules/transitions/default.nix
+++ b/pkgs/development/python-modules/transitions/default.nix
@@ -9,7 +9,6 @@
   pycodestyle,
   pygraphviz,
   pytestCheckHook,
-  pythonAtLeast,
   setuptools,
   six,
 }:
diff --git a/pkgs/development/python-modules/txtorcon/default.nix b/pkgs/development/python-modules/txtorcon/default.nix
index 1c4352caa48f..7bdb9a915820 100644
--- a/pkgs/development/python-modules/txtorcon/default.nix
+++ b/pkgs/development/python-modules/txtorcon/default.nix
@@ -6,15 +6,11 @@
   cryptography,
   fetchPypi,
   geoip,
-  idna,
   incremental,
   lsof,
   mock,
-  pyopenssl,
   pytestCheckHook,
-  python,
   pythonOlder,
-  service-identity,
   twisted,
   zope-interface,
 }:
diff --git a/pkgs/development/python-modules/umap-learn/default.nix b/pkgs/development/python-modules/umap-learn/default.nix
index 6f2039fe2320..8a6f51bded2a 100644
--- a/pkgs/development/python-modules/umap-learn/default.nix
+++ b/pkgs/development/python-modules/umap-learn/default.nix
@@ -17,7 +17,6 @@
   scikit-learn,
   scipy,
   seaborn,
-  tbb,
   tensorflow,
   tensorflow-probability,
   tqdm,
diff --git a/pkgs/development/python-modules/umodbus/default.nix b/pkgs/development/python-modules/umodbus/default.nix
index 0ccefecf0d8c..d45aebe8d062 100644
--- a/pkgs/development/python-modules/umodbus/default.nix
+++ b/pkgs/development/python-modules/umodbus/default.nix
@@ -5,7 +5,6 @@
   pyserial,
   pytestCheckHook,
   pythonOlder,
-  setuptools,
 }:
 
 buildPythonPackage rec {
diff --git a/pkgs/development/python-modules/validator-collection/default.nix b/pkgs/development/python-modules/validator-collection/default.nix
index 60cc3c9c6f5e..fbec2841fcdb 100644
--- a/pkgs/development/python-modules/validator-collection/default.nix
+++ b/pkgs/development/python-modules/validator-collection/default.nix
@@ -3,7 +3,6 @@
   buildPythonPackage,
   fetchFromGitHub,
   setuptools,
-  wheel,
   alabaster,
   attrs,
   babel,
diff --git a/pkgs/development/python-modules/vg/default.nix b/pkgs/development/python-modules/vg/default.nix
index a1695da99aed..69c55a42035e 100644
--- a/pkgs/development/python-modules/vg/default.nix
+++ b/pkgs/development/python-modules/vg/default.nix
@@ -6,7 +6,6 @@
   poetry-core,
   pythonOlder,
   pytestCheckHook,
-  setuptools,
 }:
 
 buildPythonPackage rec {
diff --git a/pkgs/development/python-modules/virtualenv/default.nix b/pkgs/development/python-modules/virtualenv/default.nix
index 331164405bf9..6e7904dbe3cd 100644
--- a/pkgs/development/python-modules/virtualenv/default.nix
+++ b/pkgs/development/python-modules/virtualenv/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   pythonOlder,
-  isPy27,
   isPyPy,
   cython,
   distlib,
diff --git a/pkgs/development/python-modules/volvooncall/default.nix b/pkgs/development/python-modules/volvooncall/default.nix
index c3189b86623e..23677ab4ec4f 100644
--- a/pkgs/development/python-modules/volvooncall/default.nix
+++ b/pkgs/development/python-modules/volvooncall/default.nix
@@ -12,8 +12,6 @@
   pytest-asyncio,
   pytestCheckHook,
   pythonOlder,
-  setuptools,
-  websockets,
 }:
 
 buildPythonPackage rec {
diff --git a/pkgs/development/python-modules/w1thermsensor/default.nix b/pkgs/development/python-modules/w1thermsensor/default.nix
index e02dbdcdef3c..eca3bdd9302e 100644
--- a/pkgs/development/python-modules/w1thermsensor/default.nix
+++ b/pkgs/development/python-modules/w1thermsensor/default.nix
@@ -2,13 +2,10 @@
   lib,
   buildPythonPackage,
   fetchPypi,
-  pkgs,
   setuptools,
   aiofiles,
   click,
-  coverage,
   tomli,
-  pytest,
   pytest-mock,
   pytest-asyncio,
   pytestCheckHook,
diff --git a/pkgs/development/python-modules/wagtail-modeladmin/default.nix b/pkgs/development/python-modules/wagtail-modeladmin/default.nix
index 4d6f6938238c..6b4664398505 100644
--- a/pkgs/development/python-modules/wagtail-modeladmin/default.nix
+++ b/pkgs/development/python-modules/wagtail-modeladmin/default.nix
@@ -2,16 +2,10 @@
   lib,
   buildPythonPackage,
   dj-database-url,
-  django,
-  django-rq,
   fetchFromGitHub,
   flit-core,
-  freezegun,
-  google-cloud-translate,
-  polib,
   python,
   pythonOlder,
-  typing-extensions,
   wagtail,
 }:
 
diff --git a/pkgs/development/python-modules/warlock/default.nix b/pkgs/development/python-modules/warlock/default.nix
index e43688e526ad..5445631c4d15 100644
--- a/pkgs/development/python-modules/warlock/default.nix
+++ b/pkgs/development/python-modules/warlock/default.nix
@@ -6,7 +6,6 @@
   poetry-core,
   jsonpatch,
   jsonschema,
-  six,
   pytestCheckHook,
 }:
 
diff --git a/pkgs/development/python-modules/weasyprint/default.nix b/pkgs/development/python-modules/weasyprint/default.nix
index 321ee830e57c..2652a524678c 100644
--- a/pkgs/development/python-modules/weasyprint/default.nix
+++ b/pkgs/development/python-modules/weasyprint/default.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   buildPythonPackage,
-  cairosvg,
   cffi,
   cssselect2,
   fetchPypi,
diff --git a/pkgs/development/python-modules/wifi/default.nix b/pkgs/development/python-modules/wifi/default.nix
index 76d4e7f8190c..b99d4782f47b 100644
--- a/pkgs/development/python-modules/wifi/default.nix
+++ b/pkgs/development/python-modules/wifi/default.nix
@@ -5,7 +5,6 @@
   pbkdf2,
   pytestCheckHook,
   pythonOlder,
-  substituteAll,
   wirelesstools,
 }:
 
diff --git a/pkgs/development/python-modules/xarray-einstats/default.nix b/pkgs/development/python-modules/xarray-einstats/default.nix
index 5d5486dbffed..b82a8a8cd79f 100644
--- a/pkgs/development/python-modules/xarray-einstats/default.nix
+++ b/pkgs/development/python-modules/xarray-einstats/default.nix
@@ -6,7 +6,6 @@
   flit-core,
   numba,
   numpy,
-  pandas,
   pytestCheckHook,
   pythonOlder,
   scipy,
diff --git a/pkgs/development/python-modules/xlib/default.nix b/pkgs/development/python-modules/xlib/default.nix
index 1110fcbb634e..a24b9fe21a6a 100644
--- a/pkgs/development/python-modules/xlib/default.nix
+++ b/pkgs/development/python-modules/xlib/default.nix
@@ -7,7 +7,6 @@
   setuptools,
   setuptools-scm,
   xorg,
-  python,
   mock,
   pytestCheckHook,
   util-linux,
diff --git a/pkgs/development/python-modules/yamlfix/default.nix b/pkgs/development/python-modules/yamlfix/default.nix
index f2f2e7379b07..b8747bc3f0fc 100644
--- a/pkgs/development/python-modules/yamlfix/default.nix
+++ b/pkgs/development/python-modules/yamlfix/default.nix
@@ -7,7 +7,6 @@
   pdm-backend,
   pytest-freezegun,
   pytest-xdist,
-  pytest,
   pytestCheckHook,
   pythonOlder,
   ruyaml,
diff --git a/pkgs/development/python-modules/zamg/default.nix b/pkgs/development/python-modules/zamg/default.nix
index 82e6d5bb0e91..e057433c1789 100644
--- a/pkgs/development/python-modules/zamg/default.nix
+++ b/pkgs/development/python-modules/zamg/default.nix
@@ -1,7 +1,6 @@
 {
   lib,
   aiohttp,
-  aresponses,
   buildPythonPackage,
   fetchFromGitHub,
   poetry-core,
diff --git a/pkgs/development/python-modules/zigpy-cc/default.nix b/pkgs/development/python-modules/zigpy-cc/default.nix
index 7cd3ea92489c..048fc2b17d10 100644
--- a/pkgs/development/python-modules/zigpy-cc/default.nix
+++ b/pkgs/development/python-modules/zigpy-cc/default.nix
@@ -3,7 +3,6 @@
   asynctest,
   buildPythonPackage,
   fetchFromGitHub,
-  pyserial,
   pyserial-asyncio,
   pytest-asyncio,
   pytestCheckHook,
diff --git a/pkgs/development/python-modules/zulip/default.nix b/pkgs/development/python-modules/zulip/default.nix
index 9f623b01c8c6..d5bec61a0c0f 100644
--- a/pkgs/development/python-modules/zulip/default.nix
+++ b/pkgs/development/python-modules/zulip/default.nix
@@ -5,7 +5,6 @@
   fetchFromGitHub,
   setuptools,
   requests,
-  matrix-client,
   distro,
   click,
   typing-extensions,
