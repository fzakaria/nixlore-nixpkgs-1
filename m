From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ci: Interpunction
Date: Sun, 19 Jan 2025 09:49:16 +0000
Message-ID: <374991.patch.4367d51c23e6@nixpkgs.nixlore.dev>
In-Reply-To: <374991@nixpkgs.nixlore.dev>
References: <374991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374991/commits/4367d51c23e650ffadfe4248f4e5e54ef1eb505c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The latter part is structurally a full sentence, if short.

(cherry picked from commit c98e26ae4e646a2caec920ffbd362839918b5a16)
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
