From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] test
Date: Sun, 22 Jun 2025 19:25:51 +0000
Message-ID: <419072.patch.b528a99b7715@nixpkgs.nixlore.dev>
In-Reply-To: <419072@nixpkgs.nixlore.dev>
References: <419072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419072/commits/b528a99b7715a44b471762c32fe016973dc41ed3
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/workflows/labels.yml | 2 ++
 pkgs/stdenv/generic/setup.sh | 2 ++
 2 files changed, 4 insertions(+)

diff --git a/.github/workflows/labels.yml b/.github/workflows/labels.yml
index 177021ff1497..434b87538f86 100644
--- a/.github/workflows/labels.yml
+++ b/.github/workflows/labels.yml
@@ -5,6 +5,8 @@
 
 name: Labels
 
+# TEST
+
 on:
   schedule:
     - cron: '07,17,27,37,47,57 * * * *'
diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
index 4be15d11356d..09a0d1dae8b5 100644
--- a/pkgs/stdenv/generic/setup.sh
+++ b/pkgs/stdenv/generic/setup.sh
@@ -4,6 +4,8 @@ __nixpkgs_setup_set_original=$-
 set -eu
 set -o pipefail
 
+# TEST
+
 if [[ -n "${BASH_VERSINFO-}" && "${BASH_VERSINFO-}" -lt 5 ]]; then
     echo "Detected Bash version that isn't supported by Nixpkgs (${BASH_VERSION})"
     echo "Please install Bash 5 or greater to continue."
