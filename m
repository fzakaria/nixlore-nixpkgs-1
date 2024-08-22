From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.fixedPoints.toExtension: init
Date: Thu, 22 Aug 2024 08:53:12 +0000
Message-ID: <336414.rc1726638390@nixpkgs.nixlore.dev>
In-Reply-To: <336414.patch.30809ccecd64@nixpkgs.nixlore.dev>
References: <336414@nixpkgs.nixlore.dev> <336414.patch.30809ccecd64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336414#discussion_r1726638390
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -67,26 +67,16 @@ let
> [...]
> +        # Convert f0 to an overlay and use it to extend rattrs.
> +        # Legacy is:
> +        #   overrideAttrs (super: {})
> +        # We want to introduce self. We follow the convention of overlays:
> +        #   overrideAttrs (self: super: {})
> +        # Which means the first parameter can be either self or super.
> +        # This is surprising, but far better than the confusion that would
> +        # arise from flipping an overlay's parameters in some cases.

```suggestion
```

These comments of mine aren't relevant anymore.
