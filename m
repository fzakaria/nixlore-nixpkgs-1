From: "Simon Hollingshead" <me@simonhollingshead.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lib/tests/maintainers: It's maintainer-list.nix not maintainers-list.nix
Date: Thu, 22 May 2025 00:12:07 +0000
Message-ID: <409585.patch.b4e9fa35390e@nixpkgs.nixlore.dev>
In-Reply-To: <409585@nixpkgs.nixlore.dev>
References: <409585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409585/commits/b4e9fa35390e0dd20e2bbabe6559041ae4a22fd9
X-GitHub-Login: simonhollingshead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/tests/maintainers.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/tests/maintainers.nix b/lib/tests/maintainers.nix
index d04bb07ea2c8..1d3fd5630c26 100644
--- a/lib/tests/maintainers.nix
+++ b/lib/tests/maintainers.nix
@@ -1,6 +1,6 @@
 # to run these tests (and the others)
 # nix-build nixpkgs/lib/tests/release.nix
-# These tests should stay in sync with the comment in maintainers/maintainers-list.nix
+# These tests should stay in sync with the comment in maintainers/maintainer-list.nix
 {
   # The pkgs used for dependencies for the testing itself
   pkgs ? import ../.. { },
