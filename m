From: "Silvan Mosberger" <silvan.mosberger@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/18] .gitattributes: Mark ci/OWNERS as CODEOWNERS
Date: Mon, 14 Oct 2024 23:16:09 +0000
Message-ID: <348642.patch.bd43ae43124c@nixpkgs.nixlore.dev>
In-Reply-To: <348642@nixpkgs.nixlore.dev>
References: <348642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348642/commits/bd43ae43124c132430ce938158c638018c64d8bd
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ddeb2dfd9117e540bc4479d8ef359349bc29bbb5)
---
 .gitattributes | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/.gitattributes b/.gitattributes
index 01d363cbb1c1..32cd96ef9e2c 100644
--- a/.gitattributes
+++ b/.gitattributes
@@ -16,3 +16,5 @@ nixos/doc/default.nix linguist-documentation=false
 
 nixos/modules/module-list.nix merge=union
 # pkgs/top-level/all-packages.nix merge=union
+
+ci/OWNERS linguist-language=CODEOWNERS
