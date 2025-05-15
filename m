From: "aMOPel" <36712072+aMOPel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/22] Update doc/languages-frameworks/javascript.section.md
Date: Thu, 15 May 2025 19:12:13 +0000
Message-ID: <407434.patch.287b94f279ae@nixpkgs.nixlore.dev>
In-Reply-To: <407434@nixpkgs.nixlore.dev>
References: <407434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407434/commits/287b94f279aed0a73f5b53bf885566f9397b3738
X-GitHub-Login: aMOPel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Valentin Gagarin <valentin@gagarin.work>
---
 doc/languages-frameworks/javascript.section.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/doc/languages-frameworks/javascript.section.md b/doc/languages-frameworks/javascript.section.md
index bea269a50eff..d8b043173dc3 100644
--- a/doc/languages-frameworks/javascript.section.md
+++ b/doc/languages-frameworks/javascript.section.md
@@ -886,7 +886,7 @@ It works by utilizing Deno's cache functionality -- creating a reproducible cach
 
 #### buildDenoDeps {#javascript-buildDenoPackage-buildDenoDeps}
 
-For every `buildDenoPackage`, first, a [fixed output derivation](https://nix.dev/manual/nix/2.18/language/advanced-attributes.html?highlight=fixed%20output#adv-attr-outputHash) is
+For every `buildDenoPackage`, first, a [fixed output derivation](https://nix.dev/manual/nix/2.18/language/advanced-attributes.html#adv-attr-outputHash) is
 created with all the dependencies mentioned in the `deno.lock`.
 This works as follows:
 1. They are installed using `deno install`.
