From: "Samuel Tardieu" <sam@rfc1149.net>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_README.md:_mention_that_=E2=86=92_can_be_used_to_si?= =?utf-8?q?gnal_version_upgrades?=
Date: Sun, 20 Oct 2024 17:18:21 +0000
Message-ID: <350064.patch.4592e9f5c161@nixpkgs.nixlore.dev>
In-Reply-To: <350064@nixpkgs.nixlore.dev>
References: <350064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350064/commits/4592e9f5c16110bee7f6d020abda5240532ca127
X-GitHub-Login: samueltardieu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Almost 1% of contributions in nixpkgs already use the unicode "→"
character instead of the two "->" ASCII characters to signal
a version upgrade. The guide only mentions "->", which sometimes
triggers discussions about the acceptable characters to use in
commit messages, with often a reference to the current README.md.

Some people prefer to use "→" because, depending on the font, it might
have a more appealing visual aspect than "->" and look better aligned.
Some others prefer to only write using the ASCII character set and will
use "->", but nowadays everyone can display common unicode characters
such as "→". Let us make everyone happy by indicating that both kind of
arrows are acceptable.
---
 pkgs/README.md | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/README.md b/pkgs/README.md
index 1e565f1b587b..052120faa089 100644
--- a/pkgs/README.md
+++ b/pkgs/README.md
@@ -132,6 +132,8 @@ Now that this is out of the way. To add a package to Nixpkgs:
 
     https://www.mozilla.org/en-US/firefox/55.0/releasenotes/
 
+(using "→" instead of "->" is also accepted)
+
 ## Category Hierarchy
 [categories]: #category-hierarchy
 
