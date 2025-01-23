From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] stract: update meta.description
Date: Thu, 23 Jan 2025 15:50:51 +0000
Message-ID: <376162.patch.5add3285936d@nixpkgs.nixlore.dev>
In-Reply-To: <376162@nixpkgs.nixlore.dev>
References: <376162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376162/commits/5add3285936d694cd16e790391b8bdc038474568
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remove trailing period and move information to a long description for
better clarity.
---
 pkgs/by-name/st/stract/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/st/stract/package.nix b/pkgs/by-name/st/stract/package.nix
index 671028ddc5fa..bcd2b0fedfe7 100644
--- a/pkgs/by-name/st/stract/package.nix
+++ b/pkgs/by-name/st/stract/package.nix
@@ -62,7 +62,11 @@ rustPlatform.buildRustPackage {
   passthru.updateScript = unstableGitUpdater { };
 
   meta = {
-    description = "Open source web search engine hosted at stract.com targeted towards tinkerers and developers.";
+    description = "Open source web search engine";
+    longDescription = ''
+      Stract is an open source web search engine targeted towards tinkerers and
+      developers, with an official instance hosted at stract.com
+    '';
     homepage = "https://github.com/StractOrg/stract";
     license = lib.licenses.agpl3Only;
     maintainers =
