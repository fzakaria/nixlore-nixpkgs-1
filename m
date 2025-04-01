From: "koolkdev" <koolkdev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/72] Fix MacOS build (update python3.11 to python3.12) (#22)
Date: Tue, 01 Apr 2025 12:36:51 +0000
Message-ID: <395161.patch.390cc514bbfd@nixpkgs.nixlore.dev>
In-Reply-To: <395161@nixpkgs.nixlore.dev>
References: <395161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395161/commits/390cc514bbfdbeb6eefae05f4bfdf76b4bde7453
X-GitHub-Login: Hyphastorm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/workflows/build.yml | 2 +-
 wfslib                      | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/.github/workflows/build.yml b/.github/workflows/build.yml
index 5ab68c4b093e..00b26eba3964 100644
--- a/.github/workflows/build.yml
+++ b/.github/workflows/build.yml
@@ -53,7 +53,7 @@ jobs:
       run: |
            brew update
            # Temporary fix, see https://github.com/orgs/Homebrew/discussions/3895
-           brew install --overwrite python@3.11
+           brew install --overwrite python@3.12
            brew install llvm
            brew install macfuse
            echo "LDFLAGS=-L/usr/local/opt/llvm/lib" >> $GITHUB_ENV
diff --git a/wfslib b/wfslib
index fa95ad9cd0cf..3e4ffdce5c07 160000
--- a/wfslib
+++ b/wfslib
@@ -1 +1 @@
-Subproject commit fa95ad9cd0cfa1783a6d0111d09d0b43a3b80dcb
+Subproject commit 3e4ffdce5c07e40536e81ab0251f5e2f7f3d3edb
