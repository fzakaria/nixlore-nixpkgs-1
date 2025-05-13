From: "Will Gordon" <wgordon@redhat.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: remove comment referencing missing script
Date: Tue, 13 May 2025 15:30:51 +0000
Message-ID: <406773.patch.a0bd5306eb0d@nixpkgs.nixlore.dev>
In-Reply-To: <406773@nixpkgs.nixlore.dev>
References: <406773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406773/commits/a0bd5306eb0dd01492a24c9be498225570203982
X-GitHub-Login: wgordon17
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index f96cb396fbc3..d118c8e30127 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -53,8 +53,7 @@
    More fields may be added in the future, however, in order to comply with GDPR this file should stay as minimal as possible.
 
    When editing this file:
-    * keep the list alphabetically sorted, check with:
-        nix-instantiate --eval maintainers/scripts/check-maintainers-sorted.nix
+    * keep the list alphabetically sorted
     * test the validity of the format with:
         nix-build lib/tests/maintainers.nix
 
