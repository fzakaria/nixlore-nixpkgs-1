From: "bdesham" <bdesham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swiftformat: add linux plartform, 0.47.10 -> 0.54.3
Date: Sat, 31 Aug 2024 22:28:37 +0000
Message-ID: <338533.rc1739928400@nixpkgs.nixlore.dev>
In-Reply-To: <338533.patch.c8ea4284150b@nixpkgs.nixlore.dev>
References: <338533@nixpkgs.nixlore.dev> <338533.patch.c8ea4284150b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338533#discussion_r1739928400
X-GitHub-Login: bdesham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/swiftformat/default.nix b/pkgs/development/tools/swiftformat/default.nix
> @@ -1,45 +1,46 @@
> [...]
> -# and available in the expected place. The values of sandboxProfile and
> -# hydraPlatforms are copied pretty directly from the MacVim derivation, which
> -# is also impure.
> -
> +{
> +  stdenv,
> +  lib,
> +  fetchurl,

```suggestion
  fetchurl,
  swiftformat,
  testers,
```
