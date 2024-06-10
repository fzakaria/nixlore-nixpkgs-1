From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nhost-cli: hard code the binary name
Date: Mon, 10 Jun 2024 00:07:47 +0000
Message-ID: <318651.patch.0fb8bfe828c7@nixpkgs.nixlore.dev>
In-Reply-To: <318651@nixpkgs.nixlore.dev>
References: <318651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318651/commits/0fb8bfe828c7f0f8278f96addce1a9837ab89785
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nh/nhost-cli/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/nh/nhost-cli/package.nix b/pkgs/by-name/nh/nhost-cli/package.nix
index 450df1c7a143..c0084bb6cc95 100644
--- a/pkgs/by-name/nh/nhost-cli/package.nix
+++ b/pkgs/by-name/nh/nhost-cli/package.nix
@@ -24,7 +24,7 @@ buildGoModule rec {
   ];
 
   postInstall = ''
-    mv $out/bin/cli $out/bin/${meta.mainProgram}
+    mv $out/bin/cli $out/bin/nhost
   '';
 
   meta = {
