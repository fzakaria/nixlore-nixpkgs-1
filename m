From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ci: Interpunction
Date: Wed, 15 Jan 2025 05:56:36 +0000
Message-ID: <373939.patch.c98e26ae4e64@nixpkgs.nixlore.dev>
In-Reply-To: <373939@nixpkgs.nixlore.dev>
References: <373939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373939/commits/c98e26ae4e646a2caec920ffbd362839918b5a16
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The latter part is structurally a full sentence, if short.
---
 .github/workflows/check-nix-format.yml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/.github/workflows/check-nix-format.yml b/.github/workflows/check-nix-format.yml
index b99893556ea5..96727ee994e6 100644
--- a/.github/workflows/check-nix-format.yml
+++ b/.github/workflows/check-nix-format.yml
@@ -94,7 +94,7 @@ jobs:
             echo
             echo "nixfmt ${unformattedFiles[*]@Q}"
             echo
-            echo "Make sure your branch is up to date with master, rebase if not."
+            echo "Make sure your branch is up to date with master; rebase if not."
             echo "If you're having trouble, please ping @NixOS/nix-formatting"
             exit 1
           fi
