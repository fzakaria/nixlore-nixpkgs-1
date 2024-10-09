From: "Silvan Mosberger" <silvan.mosberger@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] .gitattributes: Mark ci/OWNERS as CODEOWNERS
Date: Wed, 09 Oct 2024 22:32:37 +0000
Message-ID: <347610.patch.ddeb2dfd9117@nixpkgs.nixlore.dev>
In-Reply-To: <347610@nixpkgs.nixlore.dev>
References: <347610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347610/commits/ddeb2dfd9117e540bc4479d8ef359349bc29bbb5
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
