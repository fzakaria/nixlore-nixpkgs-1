From: "Thomas Gerbet" <thomas.gerbet@enalean.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ci: add the security team to the codeowners of the ci/ directory
Date: Mon, 15 Jul 2024 15:23:43 +0000
Message-ID: <327398.patch.7a44a7b081a8@nixpkgs.nixlore.dev>
In-Reply-To: <327398@nixpkgs.nixlore.dev>
References: <327398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327398/commits/7a44a7b081a8af270b1447a546528e63a3ff0874
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Given its content is used in items already code-owned by the security
team it should have the same level of scrutiny.
---
 .github/CODEOWNERS | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/.github/CODEOWNERS b/.github/CODEOWNERS
index 24be3d045d3a..e2bd963249bc 100644
--- a/.github/CODEOWNERS
+++ b/.github/CODEOWNERS
@@ -14,7 +14,7 @@
 # CI
 /.github/workflows @NixOS/Security @Mic92 @zowoq
 /.github/workflows/check-nix-format.yml @infinisil
-/ci @infinisil
+/ci @infinisil @NixOS/Security
 
 # Develompent support
 /.editorconfig @Mic92 @zowoq
