From: "Silvan Mosberger" <silvan.mosberger@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] OWNERS: Change ownership of pkgs-lib
Date: Mon, 13 Jan 2025 21:27:33 +0000
Message-ID: <373558.patch.df57e1cc3eba@nixpkgs.nixlore.dev>
In-Reply-To: <373558@nixpkgs.nixlore.dev>
References: <373558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373558/commits/df57e1cc3eba41fe8647af61f74838c5ceca4ba3
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ci/OWNERS | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/ci/OWNERS b/ci/OWNERS
index 45cd1a2b621a..9ddaec0a5afd 100644
--- a/ci/OWNERS
+++ b/ci/OWNERS
@@ -60,10 +60,9 @@
 /pkgs/build-support/setup-hooks                  @Ericson2314
 /pkgs/build-support/setup-hooks/auto-patchelf.sh @layus
 /pkgs/by-name/au/auto-patchelf                   @layus
-/pkgs/pkgs-lib                                   @infinisil
+
 ## Format generators/serializers
-/pkgs/pkgs-lib/formats/libconfig                 @h7x4
-/pkgs/pkgs-lib/formats/hocon                     @h7x4
+/pkgs/pkgs-lib                                   @Stunkymonkey @h7x4
 
 # Nixpkgs build-support
 /pkgs/build-support/writers @lassulus @Profpatsch
