From: "maryjane" <ndukauba.oluchi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/doc: Fix outdated references in the NixOS manual
Date: Thu, 20 Mar 2025 18:14:03 +0000
Message-ID: <391626.patch.0f177ec31224@nixpkgs.nixlore.dev>
In-Reply-To: <391626@nixpkgs.nixlore.dev>
References: <391626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391626/commits/0f177ec3122499cc130be7e6519c789588638b54
X-GitHub-Login: OluchiTheAnalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/development/writing-documentation.chapter.md | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/doc/manual/development/writing-documentation.chapter.md b/nixos/doc/manual/development/writing-documentation.chapter.md
index 2e9dffd22ba8..07c459e1b2a4 100644
--- a/nixos/doc/manual/development/writing-documentation.chapter.md
+++ b/nixos/doc/manual/development/writing-documentation.chapter.md
@@ -11,12 +11,12 @@ The sources of the [](#book-nixos-manual) are in the
 [`nixos/doc/manual`](https://github.com/NixOS/nixpkgs/tree/master/nixos/doc/manual)
 subdirectory of the Nixpkgs repository.
 
-You can quickly validate your edits with `make`:
+You can quickly validate your edits with `devmode`:
 
 ```ShellSession
 $ cd /path/to/nixpkgs/nixos/doc/manual
 $ nix-shell
-nix-shell$ devmode
+[nix-shell:~]$ devmode
 ```
 
 Once you are done making modifications to the manual, it's important to
