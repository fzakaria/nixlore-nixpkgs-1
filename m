From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ci/eval: Fix example command in README.md
Date: Tue, 03 Dec 2024 19:12:59 +0000
Message-ID: <361529.patch.d598984f085e@nixpkgs.nixlore.dev>
In-Reply-To: <361529@nixpkgs.nixlore.dev>
References: <361529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361529/commits/d598984f085e6a49ca97c67c1e0239412e461f2b
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ci/eval/README.md | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/ci/eval/README.md b/ci/eval/README.md
index 020e7127f51a..ecf9a82c0b04 100644
--- a/ci/eval/README.md
+++ b/ci/eval/README.md
@@ -5,8 +5,8 @@ The code in this directory is used by the [eval.yml](../../.github/workflows/eva
 Furthermore it also allows local evaluation using
 ```
 nix-build ci -A eval.full \
-  --max-jobs 4
-  --cores 2
+  --max-jobs 4 \
+  --cores 2 \
   --arg chunkSize 10000
 ```
 
