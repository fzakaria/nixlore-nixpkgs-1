From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/doc/perlless: remove outdated warning
Date: Thu, 05 Sep 2024 07:07:11 +0000
Message-ID: <339727.patch.a5cfd68cb192@nixpkgs.nixlore.dev>
In-Reply-To: <339727@nixpkgs.nixlore.dev>
References: <339727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339727/commits/a5cfd68cb1924b961be5cf2d86d9ac6cbe58fa5b
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/configuration/profiles/perlless.section.md | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/nixos/doc/manual/configuration/profiles/perlless.section.md b/nixos/doc/manual/configuration/profiles/perlless.section.md
index bf055971cfc4..9ee70ed3b49c 100644
--- a/nixos/doc/manual/configuration/profiles/perlless.section.md
+++ b/nixos/doc/manual/configuration/profiles/perlless.section.md
@@ -1,11 +1,5 @@
 # Perlless {#sec-perlless}
 
-::: {.warning}
-If you enable this profile, you will NOT be able to switch to a new
-configuration and thus you will not be able to rebuild your system with
-nixos-rebuild!
-:::
-
 Render your system completely perlless (i.e. without the perl interpreter). This
 includes a mechanism so that your build fails if it contains a Nix store path
 that references the string "perl".
