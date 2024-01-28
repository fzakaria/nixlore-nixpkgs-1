From: "Robert Hensing" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/23] types.attrTag: Remove unnecessary definitions override
Date: Sun, 28 Jan 2024 15:40:21 +0000
Message-ID: <284551.patch.35fe538330b7@nixpkgs.nixlore.dev>
In-Reply-To: <284551@nixpkgs.nixlore.dev>
References: <284551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284551/commits/35fe538330b738b90d527d908ee487e38d42de40
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Committing because tests pass.

Co-authored-by: Silvan Mosberger <github@infinisil.com>
---
 lib/types.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/lib/types.nix b/lib/types.nix
index f7d878dfcbc5..c7e8ddcedd95 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -658,7 +658,6 @@ rec {
               "${lib.showOption prefix}" =
                 tagOption // {
                   loc = prefix ++ [ tagName ];
-                  definitions = [];
                 };
             })
             tags;
