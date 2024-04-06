From: "Tharun T" <tharun242424@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fix hasAttrByPath typo
Date: Sat, 06 Apr 2024 08:36:25 +0000
Message-ID: <302042.patch.0a0e91e1025f@nixpkgs.nixlore.dev>
In-Reply-To: <302042@nixpkgs.nixlore.dev>
References: <302042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302042/commits/0a0e91e1025f8ba47d18eae536336d0a52d25715
X-GitHub-Login: dottharun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/attrsets.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/lib/attrsets.nix b/lib/attrsets.nix
index de5968b95348..49d311ed37b3 100644
--- a/lib/attrsets.nix
+++ b/lib/attrsets.nix
@@ -87,9 +87,9 @@ rec {
     Nix has a [has attribute operator `?`](https://nixos.org/manual/nix/stable/language/operators#has-attribute), which is sufficient for such queries, as long as the number of attributes is static. For example:
 
     ```nix
-    (x?a.b) == hasAttryByPath ["a" "b"] x
+    (x?a.b) == hasAttrByPath ["a" "b"] x
     # and
-    (x?${f p}."example.com") == hasAttryByPath [ (f p) "example.com" ] x
+    (x?${f p}."example.com") == hasAttrByPath [ (f p) "example.com" ] x
     ```
 
     **Laws**:
