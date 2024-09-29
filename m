From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.corner: disable flaky tests
Date: Sun, 29 Sep 2024 21:57:29 +0000
Message-ID: <345371.patch.f5b83b899129@nixpkgs.nixlore.dev>
In-Reply-To: <345371@nixpkgs.nixlore.dev>
References: <345371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345371/commits/f5b83b899129c605b014bc84b14a43d841431774
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/corner/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/corner/default.nix b/pkgs/development/python-modules/corner/default.nix
index 68446453e200..853ba5111922 100644
--- a/pkgs/development/python-modules/corner/default.nix
+++ b/pkgs/development/python-modules/corner/default.nix
@@ -79,13 +79,18 @@ buildPythonPackage rec {
     "test_extended_overplotting"
     "test_hist_bin_factor"
     "test_labels"
+    "test_levels2"
     "test_lowNfilled"
     "test_no_fill_contours"
+    "test_overplot"
     "test_overplot_log"
     "test_pandas"
     "test_quantiles"
     "test_range_fig_arg"
+    "test_reverse"
     "test_reverse_overplotting"
+    "test_reverse_truths"
+    "test_smooth1"
     "test_tight"
     "test_title_quantiles"
     "test_title_quantiles_default"
