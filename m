From: "NAHO" <90870942+trueNAHO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] workflows: lock macOS runner to macos-14
Date: Fri, 27 Dec 2024 00:03:54 +0000
Message-ID: <368442.patch.dbd20ce0eb83@nixpkgs.nixlore.dev>
In-Reply-To: <368442@nixpkgs.nixlore.dev>
References: <368442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368442/commits/dbd20ce0eb83ec5cffe11f2fa3feb78ca3f36506
X-GitHub-Login: trueNAHO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/workflows/check-shell.yml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/.github/workflows/check-shell.yml b/.github/workflows/check-shell.yml
index d3ac3690641a..fda7db309e75 100644
--- a/.github/workflows/check-shell.yml
+++ b/.github/workflows/check-shell.yml
@@ -23,7 +23,7 @@ jobs:
 
   aarch64-darwin:
     name: shell-check-aarch64-darwin
-    runs-on: macos-latest
+    runs-on: macos-14
     steps:
       - uses: actions/checkout@11bd71901bbe5b1630ceea73d27597364c9af683 # v4.2.2
         with:
