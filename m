From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] darwin.stdenv: improvements and overrideSDK rewrite
Date: Fri, 22 Mar 2024 17:09:42 +0000
Message-ID: <287609.rc1535917898@nixpkgs.nixlore.dev>
In-Reply-To: <287609.patch.f61e189ad369@nixpkgs.nixlore.dev>
References: <287609@nixpkgs.nixlore.dev> <287609.patch.f61e189ad369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287609#discussion_r1535917898
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/darwin/override-sdk.nix b/pkgs/stdenv/darwin/override-sdk.nix
> @@ -0,0 +1,412 @@
> +# The basic algorithm is to rewrite the propagated inputs of a package and any of its
> +# own propagated inputs recurssively to replace references from the default SDK with
> +# those from the requested SDK version. This is done across all propagated inputs to
> +# avoid making assumptions about how those inputs are being used.
> +#
> +# For example, packages may propgate target-target dependencies with the expectation that

```suggestion
# For example, packages may propagate target-target dependencies with the expectation that
```
