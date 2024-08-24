From: "Silvan Mosberger" <contact@infinisil.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] workflows/check-nix-format: Mention who to ping for trouble
Date: Sat, 24 Aug 2024 23:14:36 +0000
Message-ID: <337118.patch.e120425bb231@nixpkgs.nixlore.dev>
In-Reply-To: <337118@nixpkgs.nixlore.dev>
References: <337118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337118/commits/e120425bb231c7b954cea3bbb469b113d651ae0e
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The formatting team can't be looking through all PRs to see if anybody
is struggling.
---
 .github/workflows/check-nix-format.yml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/.github/workflows/check-nix-format.yml b/.github/workflows/check-nix-format.yml
index 96a1a0971555..22ad83ba953b 100644
--- a/.github/workflows/check-nix-format.yml
+++ b/.github/workflows/check-nix-format.yml
@@ -85,5 +85,6 @@ jobs:
             echo "Some new/changed Nix files are not properly formatted"
             echo "Please go to the Nixpkgs root directory, run \`nix-shell\`, then:"
             echo "nixfmt ${unformattedFiles[*]@Q}"
+            echo "If you're having trouble, please ping @NixOS/nix-formatting"
             exit 1
           fi
