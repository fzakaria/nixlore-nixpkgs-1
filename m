From: "aMOPel" <36712072+aMOPel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/22] Update doc/languages-frameworks/javascript.section.md
Date: Thu, 15 May 2025 19:12:14 +0000
Message-ID: <407434.patch.0ffa7b88a268@nixpkgs.nixlore.dev>
In-Reply-To: <407434@nixpkgs.nixlore.dev>
References: <407434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407434/commits/0ffa7b88a268f141aeb765b91704f8b4c1119053
X-GitHub-Login: aMOPel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Valentin Gagarin <valentin@gagarin.work>
---
 doc/languages-frameworks/javascript.section.md | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/doc/languages-frameworks/javascript.section.md b/doc/languages-frameworks/javascript.section.md
index d8b043173dc3..d689c37aadb5 100644
--- a/doc/languages-frameworks/javascript.section.md
+++ b/doc/languages-frameworks/javascript.section.md
@@ -890,11 +890,11 @@ For every `buildDenoPackage`, first, a [fixed output derivation](https://nix.dev
 created with all the dependencies mentioned in the `deno.lock`.
 This works as follows:
 1. They are installed using `deno install`.
-2. All non-reproducible data is pruned.
-3. The directories `.deno`, `node_modules` and `vendor` are copied to `$out`.
-4. The output of the FOD is checked against the `denoDepsHash`.
-5. The output is copied into the build of `buildDenoPackage`, which is not an FOD.
-6. The dependencies are installed again using `deno install`, this time from the local cache only.
+1. All non-reproducible data is pruned.
+1. The directories `.deno`, `node_modules` and `vendor` are copied to `$out`.
+1. The output of the FOD is checked against the `denoDepsHash`.
+1. The output is copied into the build of `buildDenoPackage`, which is not an FOD.
+1. The dependencies are installed again using `deno install`, this time from the local cache only.
 
 The `buildDenoDeps` derivation is in `passthru`, so it can be accessed from a `buildDenoPackage` derivation with `.denoDeps`
 
