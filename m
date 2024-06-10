From: "Robert Hensing" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 006/100] types.attrTag: Remove unnecessary definitions override
Date: Mon, 10 Jun 2024 10:25:31 +0000
Message-ID: <318756.patch.7e7e517b8172@nixpkgs.nixlore.dev>
In-Reply-To: <318756@nixpkgs.nixlore.dev>
References: <318756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318756/commits/7e7e517b81723fc1a63b9846092f27068c1977ec
X-GitHub-Login: thillux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Committing because tests pass.

Co-authored-by: Silvan Mosberger <github@infinisil.com>
---
 lib/types.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/lib/types.nix b/lib/types.nix
index e259653caf7c..91917b171da0 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -646,7 +646,6 @@ rec {
               "${lib.showOption prefix}" =
                 tagOption // {
                   loc = prefix ++ [ tagName ];
-                  definitions = [];
                 };
             })
             tags;
