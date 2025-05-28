From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] nixos/nufetch: init module
Date: Wed, 28 May 2025 20:19:13 +0000
Message-ID: <411780.rc2112677490@nixpkgs.nixlore.dev>
In-Reply-To: <411780.patch.555823a2159f@nixpkgs.nixlore.dev>
References: <411780@nixpkgs.nixlore.dev> <411780.patch.555823a2159f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411780#discussion_r2112677490
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nu/nufetch-for-nixos-module/package.nix b/pkgs/by-name/nu/nufetch-for-nixos-module/package.nix
> @@ -0,0 +1,25 @@
> [...]
> +pkgs.neofetch.overrideAttrs (old: {
> +  pname = "nufetch-for-nixos-module";
> +  patches = (old.patches or [ ]) ++ [ ./patches/neofetch-nixos-module.patch ];
> +  postPatch =
> +    (old.postPatch or "")
> +    + ''
> +      echo ">>> neofetch-nixos-module.patch applied"
> +    '';

```suggestion
```
