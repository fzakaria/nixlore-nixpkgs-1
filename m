From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lunarvim: init at 1.3.0
Date: Wed, 18 Oct 2023 15:31:43 +0000
Message-ID: <261103.rc1364092194@nixpkgs.nixlore.dev>
In-Reply-To: <261103.patch.1d6f7bfae983@nixpkgs.nixlore.dev>
References: <261103@nixpkgs.nixlore.dev> <261103.patch.1d6f7bfae983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261103#discussion_r1364092194
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/lunarvim/package.nix b/pkgs/by-name/lu/lunarvim/package.nix
> @@ -0,0 +1,128 @@
> [...]
> +    repo = "LunarVim";
> +    rev = "refs/tags/${finalAttrs.version}";
> +    hash = "sha256-z1Cw3wGpFDmlrAIy7rrjlMtzcW7a6HWSjI+asEDcGPA=";
> +  };
> +
> +  # Pull in the fix for Nerd Fonts until the next release
> +  patches = [(
> +    fetchurl {

```suggestion
    fetchpatch {
```
please use fetchpatch instead
