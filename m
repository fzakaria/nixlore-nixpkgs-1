From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] beancount-ing-diba: Do not propagate build inputs
Date: Tue, 08 Jul 2025 06:04:06 +0000
Message-ID: <423410.patch.8a295bd00177@nixpkgs.nixlore.dev>
In-Reply-To: <423410@nixpkgs.nixlore.dev>
References: <423410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423410/commits/8a295bd001771af2d8b9653b297b753cc7fd745f
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 pkgs/applications/office/beancount/beancount-ing-diba.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/office/beancount/beancount-ing-diba.nix b/pkgs/applications/office/beancount/beancount-ing-diba.nix
index 2a4b567177e8..6b1ecca16b29 100644
--- a/pkgs/applications/office/beancount/beancount-ing-diba.nix
+++ b/pkgs/applications/office/beancount/beancount-ing-diba.nix
@@ -19,7 +19,7 @@ python3.pkgs.buildPythonApplication rec {
 
   format = "pyproject";
 
-  propagatedBuildInputs = [
+  buildInputs = [
     beancount
     beangulp
   ];
