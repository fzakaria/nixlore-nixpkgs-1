From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 013/100] json2ts: add meta.changelog
Date: Fri, 04 Oct 2024 18:24:11 +0000
Message-ID: <346488.patch.bddddf15b9f2@nixpkgs.nixlore.dev>
In-Reply-To: <346488@nixpkgs.nixlore.dev>
References: <346488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346488/commits/bddddf15b9f24e4120cf32613c172a7ad0ee23b6
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/js/json2ts/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/js/json2ts/package.nix b/pkgs/by-name/js/json2ts/package.nix
index 38243c4d4a2f..1518898b3de4 100644
--- a/pkgs/by-name/js/json2ts/package.nix
+++ b/pkgs/by-name/js/json2ts/package.nix
@@ -18,6 +18,7 @@ buildNpmPackage {
     mainProgram = "json2ts";
     description = "Compile JSON Schema to TypeScript type declarations";
     homepage = "https://github.com/bcherny/json-schema-to-typescript";
+    changelog = "https://github.com/bcherny/json-schema-to-typescript/blob/master/CHANGELOG.md";
     license = licenses.mit;
     maintainers = with maintainers; [ hsjobeki ];
     platforms = platforms.all;
