From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] gn: modernize; add marcin-serwin and emilylange to maintainers; 0-unstable-2025-04-28 -> 0-unstable-2025-06-19
Date: Fri, 08 Aug 2025 20:41:22 +0000
Message-ID: <419337.rc2263954763@nixpkgs.nixlore.dev>
In-Reply-To: <419337.patch.28cefc6266c4@nixpkgs.nixlore.dev>
References: <419337@nixpkgs.nixlore.dev> <419337.patch.28cefc6266c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419337#discussion_r2263954763
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gn/gn/package.nix b/pkgs/by-name/gn/gn/package.nix
> @@ -5,19 +5,27 @@
> [...]
> +  version ?
> +    # This is a workaround for update-source-version to be able to update this
> +    let
> +      _version = "0-unstable-2025-04-28";
> +    in
> +    _version,
> +  rev ? "85cc21e94af590a267c1c7a47020d9b420f8a033",
> +  hash ? "sha256-nc0ls1xKYq80mwPeOQpUI62x7ClBhaXaDGazoXdKFbg=",

In d5e34f845f91e7bf537dcfa5f8ca8db56e15d7d8:

```diff
diff --git a/pkgs/by-name/gn/gn/package.nix b/pkgs/by-name/gn/gn/package.nix
index 7251d77e0b1c..752ada43ae1b 100644
--- a/pkgs/by-name/gn/gn/package.nix
+++ b/pkgs/by-name/gn/gn/package.nix
@@ -15,7 +15,7 @@
     in
     _version,
   rev ? "85cc21e94af590a267c1c7a47020d9b420f8a033",
-  hash ? "sha256-nc0ls1xKYq80mwPeOQpUI62x7ClBhaXaDGazoXdKFbg=",
+  hash ? "sha256-SYpWYvGGNLMZPR1LdKKgubbv+4QcxRw8EYp7cNI5wQQ=",
 }:
 
 stdenv.mkDerivation {
```
