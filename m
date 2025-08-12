From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-of-theseus: init at 0-unstable-2023-02-13
Date: Tue, 12 Aug 2025 20:03:47 +0000
Message-ID: <391587.c3180849907@nixpkgs.nixlore.dev>
In-Reply-To: <391587@nixpkgs.nixlore.dev>
References: <391587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391587#issuecomment-3180849907
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**issue**: `version` does not match authorship date of commit in `rev`

The `version` attribute isn't set to the correct date (should be November 25th, 2023 and not February 13th, 2023)

``` diff
diff --git a/pkgs/by-name/gi/git-of-theseus/package.nix b/pkgs/by-name/gi/git-of-theseus/package.nix
index 9dd47827bae1..9bc6f303c478 100644
--- a/pkgs/by-name/gi/git-of-theseus/package.nix
+++ b/pkgs/by-name/gi/git-of-theseus/package.nix
@@ -5,7 +5,7 @@
 }:
 python3.pkgs.buildPythonApplication {
   pname = "git-of-theseus";
-  version = "0-unstable-2023-02-13";
+  version = "0-unstable-2023-11-25";
   pyproject = true;

   src = fetchFromGitHub {

```
