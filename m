From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] terraform-plugin-docs: add meta.{changelog,mainProgram}
Date: Wed, 01 Nov 2023 07:11:28 +0000
Message-ID: <264756.patch.d7cd2337c8e5@nixpkgs.nixlore.dev>
In-Reply-To: <264756@nixpkgs.nixlore.dev>
References: <264756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264756/commits/d7cd2337c8e5929d6d33a2e21cbfff383e655634
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Philipp Böschen <catouc@philipp.boeschen.me>
---
 pkgs/by-name/te/terraform-plugin-docs/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/te/terraform-plugin-docs/package.nix b/pkgs/by-name/te/terraform-plugin-docs/package.nix
index dbe9ba723c3c..85c0dd25d0fe 100644
--- a/pkgs/by-name/te/terraform-plugin-docs/package.nix
+++ b/pkgs/by-name/te/terraform-plugin-docs/package.nix
@@ -16,7 +16,9 @@ buildGoModule rec {
   meta = with lib; {
     description = "Generate and validate Terraform plugin/provider documentation";
     homepage = "https://github.com/hashicorp/terraform-plugin-docs";
+    changelog = "https://github.com/hashicorp/terraform-plugin-docs/releases/tag/v${version}";
     license = licenses.mpl20;
+    mainProgram = "tfplugindocs";
     maintainers = with maintainers; [ lewo ];
   };
 }
