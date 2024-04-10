From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adventure-games-studio: init at 3.6.1.23
Date: Wed, 10 Apr 2024 20:44:18 +0000
Message-ID: <303177.rc1560035458@nixpkgs.nixlore.dev>
In-Reply-To: <303177.patch.fe63779ae2b0@nixpkgs.nixlore.dev>
References: <303177@nixpkgs.nixlore.dev> <303177.patch.fe63779ae2b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303177#discussion_r1560035458
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ad/adventure-games-studio/package.nix b/pkgs/by-name/ad/adventure-games-studio/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +  dontBuild = true;
> +
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p $out/{bin,share}
> +    cp usr/bin/ags $out/bin/ags
> +    cp -r usr/share $out/share
> +    runHook PostInstall

```suggestion
    runHook postInstall
```
