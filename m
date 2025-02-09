From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.clarifai: disable more test paths
Date: Sun, 09 Feb 2025 10:13:03 +0000
Message-ID: <380583.patch.57b46ab866d1@nixpkgs.nixlore.dev>
In-Reply-To: <380583@nixpkgs.nixlore.dev>
References: <380583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380583/commits/57b46ab866d12bcafaf4236c63e690605a2e3113
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/clarifai/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/clarifai/default.nix b/pkgs/development/python-modules/clarifai/default.nix
index 650ea7192de0..604f93d87e59 100644
--- a/pkgs/development/python-modules/clarifai/default.nix
+++ b/pkgs/development/python-modules/clarifai/default.nix
@@ -79,6 +79,8 @@ buildPythonPackage rec {
     # Tests require network access and API key
     "tests/cli/test_compute_orchestration.py"
     "tests/runners/test_anymodel.py"
+    "tests/runners/test_download_checkpoints.py"
+    "tests/runners/test_runners.py"
     "tests/runners/test_textmodel.py"
     "tests/runners/test_url_fetcher.py"
     "tests/test_app.py"
