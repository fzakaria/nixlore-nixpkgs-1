From: "Winter" <winter@winter.cafe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] OWNERS: add winterqt to `.github/workflows` and `ci/`
Date: Tue, 13 May 2025 19:10:48 +0000
Message-ID: <406825.patch.45d186d14807@nixpkgs.nixlore.dev>
In-Reply-To: <406825@nixpkgs.nixlore.dev>
References: <406825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406825/commits/45d186d14807ecb94b283be7a626b123bcfe03de
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I feel like I've done enough work on this that I can effectively review
any changes going forward. :)
---
 ci/OWNERS | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/ci/OWNERS b/ci/OWNERS
index 7ba49641ca88..0ce8e7736872 100644
--- a/ci/OWNERS
+++ b/ci/OWNERS
@@ -15,11 +15,11 @@
 
 # CI
 /.github/*_TEMPLATE*                    @SigmaSquadron
-/.github/workflows                      @NixOS/Security @Mic92 @zowoq @infinisil @azuwis @wolfgangwalther
+/.github/workflows                      @NixOS/Security @Mic92 @zowoq @infinisil @azuwis @winterqt @wolfgangwalther
 /.github/workflows/check-format.yml     @infinisil @wolfgangwalther
 /.github/workflows/codeowners-v2.yml    @infinisil @wolfgangwalther
 /.github/workflows/nixpkgs-vet.yml      @infinisil @philiptaron @wolfgangwalther
-/ci                                     @infinisil @philiptaron @NixOS/Security @wolfgangwalther
+/ci                                     @infinisil @philiptaron @NixOS/Security @winterqt @wolfgangwalther
 /ci/OWNERS                              @infinisil @philiptaron
 
 # Development support
