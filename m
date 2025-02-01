From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] OWNERS: add wolfgangwalther to ci/workflows
Date: Sat, 01 Feb 2025 10:50:46 +0000
Message-ID: <378509.patch.f1e8cbd2f29f@nixpkgs.nixlore.dev>
In-Reply-To: <378509@nixpkgs.nixlore.dev>
References: <378509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378509/commits/f1e8cbd2f29fc6348bdfb1104e4dc270b1a71a9f
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ci/OWNERS | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/ci/OWNERS b/ci/OWNERS
index 8547d650348a..f5caca6923d2 100644
--- a/ci/OWNERS
+++ b/ci/OWNERS
@@ -15,11 +15,11 @@
 
 # CI
 /.github/*_TEMPLATE*                    @SigmaSquadron
-/.github/workflows                      @NixOS/Security @Mic92 @zowoq @infinisil @azuwis
-/.github/workflows/check-nix-format.yml @infinisil
-/.github/workflows/codeowners-v2.yml    @infinisil
-/.github/workflows/nixpkgs-vet.yml      @infinisil @philiptaron
-/ci                                     @infinisil @philiptaron @NixOS/Security
+/.github/workflows                      @NixOS/Security @Mic92 @zowoq @infinisil @azuwis @wolfgangwalther
+/.github/workflows/check-nix-format.yml @infinisil @wolfgangwalther
+/.github/workflows/codeowners-v2.yml    @infinisil @wolfgangwalther
+/.github/workflows/nixpkgs-vet.yml      @infinisil @philiptaron @wolfgangwalther
+/ci                                     @infinisil @philiptaron @NixOS/Security @wolfgangwalther
 /ci/OWNERS                              @infinisil @philiptaron
 
 # Development support
