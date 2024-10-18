From: "Atemu" <git@atemu.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] CONTRIBUTING: add practical advice section heading
Date: Fri, 18 Oct 2024 05:22:25 +0000
Message-ID: <349452.patch.8dac8f7bb297@nixpkgs.nixlore.dev>
In-Reply-To: <349452@nixpkgs.nixlore.dev>
References: <349452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349452/commits/8dac8f7bb297c4c0cd37e9837a37dbf3445a31a2
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was under the "Conventions" heading before which didn't make sense
---
 CONTRIBUTING.md | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
index bc9927fe10d2..70e45094f269 100644
--- a/CONTRIBUTING.md
+++ b/CONTRIBUTING.md
@@ -615,6 +615,11 @@ Names of files and directories should be in lowercase, with dashes between words
   As an exception, an explicit conditional expression with null can be used when fixing a important bug without triggering a mass rebuild.
   If this is done a follow up pull request _should_ be created to change the code to `lib.optional(s)`.
 
+# Practical contributing advice
+
+To contribute effectively and efficiently, you need to be aware of how the contributing process generally works.
+This section aims to document the process as we live it in Nixpkgs to set expectations right and give practical tips on how to work with it.
+
 ## I opened a PR, how do I get it merged?
 [i-opened-a-pr-how-do-i-get-it-merged]:#i-opened-a-pr-how-do-i-get-it-merged
 
