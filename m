From: "Yves Fischer" <yvesf+git@xapek.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] remove irrelevant link to workflow file in README
Date: Wed, 25 Jun 2025 20:43:10 +0000
Message-ID: <420031.patch.e6b23a481802@nixpkgs.nixlore.dev>
In-Reply-To: <420031@nixpkgs.nixlore.dev>
References: <420031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420031/commits/e6b23a481802140d8d10b0fddc6bade9516d3d72
X-GitHub-Login: yvesf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The workflow file was renamed in 7de034555644ba323a89633d69ebbd887ba4dc03.
---
 pkgs/by-name/README.md | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/README.md b/pkgs/by-name/README.md
index d19495730995..1b6e81110d0a 100644
--- a/pkgs/by-name/README.md
+++ b/pkgs/by-name/README.md
@@ -140,8 +140,6 @@ You can locally emulate the CI check using
 $ ./ci/nixpkgs-vet.sh master
 ```
 
-See [here](../../.github/workflows/nixpkgs-vet.yml) for more info.
-
 ## Recommendation for new packages with multiple versions
 
 These checks of the `pkgs/by-name` structure can cause problems in combination:
