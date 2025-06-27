From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] lib/fetchers: remove unused imports
Date: Fri, 27 Jun 2025 18:59:12 +0000
Message-ID: <420608.patch.f8b6b6f512bb@nixpkgs.nixlore.dev>
In-Reply-To: <420608@nixpkgs.nixlore.dev>
References: <420608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420608/commits/f8b6b6f512bb579d11be6a9d92ea2565641c4b08
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/fetchers.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/lib/fetchers.nix b/lib/fetchers.nix
index dc6d8f137cb3..c09dbc799103 100644
--- a/lib/fetchers.nix
+++ b/lib/fetchers.nix
@@ -193,8 +193,8 @@ rec {
     }:
     fetcher:
     let
-      inherit (lib.attrsets) genAttrs intersectAttrs removeAttrs;
-      inherit (lib.trivial) const functionArgs setFunctionArgs;
+      inherit (lib.attrsets) intersectAttrs removeAttrs;
+      inherit (lib.trivial) functionArgs setFunctionArgs;
 
       inherit (commonH hashTypes) hashSet;
       fArgs = functionArgs fetcher;
