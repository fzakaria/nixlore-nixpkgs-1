From: "deftdawg" <deftdawg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ccusage: init at 15.2.0
Date: Sun, 22 Jun 2025 19:45:17 +0000
Message-ID: <418299.c2994404443@nixpkgs.nixlore.dev>
In-Reply-To: <418299@nixpkgs.nixlore.dev>
References: <418299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418299#issuecomment-2994404443
X-GitHub-Login: deftdawg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@eleloi, I get a ccusage build error w/ when running `nix-review pr 418299` off your commit...  maybe check if this also works for you.
```diff
diff --git a/pkgs/by-name/cc/ccusage/package.nix b/pkgs/by-name/cc/ccusage/package.nix
index c354ce886..01c4ca32f 100644
--- a/pkgs/by-name/cc/ccusage/package.nix
+++ b/pkgs/by-name/cc/ccusage/package.nix
@@ -41,7 +41,7 @@ let
     fixupPhase = ''
       find $out -name "*.sh" -delete
     '';
-    outputHash = "sha256-mgJCMs6pfWHB1zsXOyj/KlgRUMkqRV6GXgJSK9o8/X4=";
+    outputHash = "sha256-Pg5tg1uHa9mLXZEKBjG6yy3Tb0BBgJHRQhv+U1XRAZk=";
     outputHashAlgo = "sha256";
     outputHashMode = "recursive";
   });
```
