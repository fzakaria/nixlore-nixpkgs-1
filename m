From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lunarvim: init at 1.3.0
Date: Wed, 18 Oct 2023 15:34:04 +0000
Message-ID: <261103.rc1364095276@nixpkgs.nixlore.dev>
In-Reply-To: <261103.patch.1d6f7bfae983@nixpkgs.nixlore.dev>
References: <261103@nixpkgs.nixlore.dev> <261103.patch.1d6f7bfae983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261103#discussion_r1364095276
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/lunarvim/package.nix b/pkgs/by-name/lu/lunarvim/package.nix
> @@ -0,0 +1,128 @@
> [...]
> +    hash = "sha256-z1Cw3wGpFDmlrAIy7rrjlMtzcW7a6HWSjI+asEDcGPA=";
> +  };
> +
> +  # Pull in the fix for Nerd Fonts until the next release
> +  patches = [(
> +    fetchurl {
> +      url = "https://github.com/LunarVim/LunarVim/commit/d187cbd03fbc8bd1b59250869e0e325518bf8798.patch";
> +      sha256 = "00677d3d5a4882d7ee5709e0494a5d8f7c58cea8bdcf467ce59222f9cc493366";

```suggestion
      hash = "sha256-BBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBB=";
```
Could you please use SRI hash?
https://nixos.org/manual/nixpkgs/stable/#fetchurl
