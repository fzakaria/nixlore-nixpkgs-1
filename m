From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] docs: improve go builder comments in `module.nix`
Date: Sat, 14 Sep 2024 04:07:31 +0000
Message-ID: <341561.rc1759661273@nixpkgs.nixlore.dev>
In-Reply-To: <341561.patch.9a6d7cc9f787@nixpkgs.nixlore.dev>
References: <341561@nixpkgs.nixlore.dev> <341561.patch.9a6d7cc9f787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341561#discussion_r1759661273
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/go/module.nix b/pkgs/build-support/go/module.nix
> @@ -1,56 +1,62 @@
> [...]
>  , modRoot ? "./"
>  
> -  # vendorHash is the SRI hash of the vendored dependencies
> -  #
> -  # if vendorHash is null, then we won't fetch any dependencies and
> -  # rely on the vendor folder within the source.
> +  # The SRI hash of the vendored dependencies.
> +  # If `vendorHash` is `nulL`, no dependencies are fetched and

```suggestion
  # If `vendorHash` is `null`, no dependencies are fetched and
```
