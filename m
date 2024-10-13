From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/11] doc/stdenv/meta: add note about using badPlatforms over broken
Date: Sun, 13 Oct 2024 05:01:22 +0000
Message-ID: <348192.patch.f70ab2c687ed@nixpkgs.nixlore.dev>
In-Reply-To: <348192@nixpkgs.nixlore.dev>
References: <348192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348192/commits/f70ab2c687edd6a3c2e1d2c06644e4c73e6da136
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/stdenv/meta.chapter.md | 1 +
 1 file changed, 1 insertion(+)

diff --git a/doc/stdenv/meta.chapter.md b/doc/stdenv/meta.chapter.md
index ddd5eb45441a..877d99311619 100644
--- a/doc/stdenv/meta.chapter.md
+++ b/doc/stdenv/meta.chapter.md
@@ -174,6 +174,7 @@ This means that `broken` can be used to express constraints, for example:
   ```
 
 This makes `broken` strictly more powerful than `meta.badPlatforms`.
+It is recommended to use `meta.badPlatforms` when only checking for the platforms.
 However `meta.availableOn` currently examines only `meta.platforms` and `meta.badPlatforms`, so `meta.broken` does not influence the default values for optional dependencies.
 
 ## Licenses {#sec-meta-license}
