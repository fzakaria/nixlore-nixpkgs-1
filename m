From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perfect_dark: init at 0-unstable-2025-08-25
Date: Wed, 27 Aug 2025 15:39:26 +0000
Message-ID: <306767.c3228720145@nixpkgs.nixlore.dev>
In-Reply-To: <306767@nixpkgs.nixlore.dev>
References: <306767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306767#issuecomment-3228720145
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**suggestion** (non-blocking): Rewrite `unfree` comment to be concise

``` diff
diff --git a/pkgs/by-name/pe/perfect_dark/package.nix b/pkgs/by-name/pe/perfect_dark/package.nix
index dcffb421d8eb..3c3b598551c1 100644
--- a/pkgs/by-name/pe/perfect_dark/package.nix
+++ b/pkgs/by-name/pe/perfect_dark/package.nix
@@ -116,9 +116,7 @@ stdenv.mkDerivation (finalAttrs: {
       mit
       # tools/mkrom/gzip
       gpl3Plus
-      # The project's original work is licensed under MIT, but a lot of
-      # it can be seen as a derivative work of an unfree piece of
-      # software. We account for that here.
+      # Derivative work of "Perfect Dark" (C) 2000 RARE Ltd.
       unfree
     ];
     maintainers = with lib.maintainers; [

```


I think having this licensing comment would be more concise and informative as it references the copyright holder by name instead of being vague ("it can be seen", "we account for 'that'")
