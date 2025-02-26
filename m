From: "uncenter" <uncenter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yazi-unwrapped: fix update script; use finalAttrs
Date: Wed, 26 Feb 2025 23:34:07 +0000
Message-ID: <385409.rc1972581223@nixpkgs.nixlore.dev>
In-Reply-To: <385409.patch.fe544f3c0878@nixpkgs.nixlore.dev>
References: <385409@nixpkgs.nixlore.dev> <385409.patch.fe544f3c0878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385409#discussion_r1972581223
X-GitHub-Login: uncenter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yazi-unwrapped/update.sh b/pkgs/by-name/ya/yazi-unwrapped/update.sh
> @@ -1,5 +1,5 @@
>  #!/usr/bin/env nix-shell
> -#!nix-shell -i bash -p bash nix-update curl coreutils jq common-updater-scripts nix-prefetch
> +#!nix-shell -i bash -p bash nix-update curl coreutils jq common-updater-scripts gawk nix

```suggestion
#!nix-shell -i bash -p bash nix-update curl coreutils jq common-updater-scripts gawk
```

Do we need `nix` here?
