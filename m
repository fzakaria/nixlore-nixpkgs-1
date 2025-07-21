From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eigenwallet: init at 2.0.3
Date: Mon, 21 Jul 2025 11:45:18 +0000
Message-ID: <422100.rc2218957972@nixpkgs.nixlore.dev>
In-Reply-To: <422100.patch.e08918b3d744@nixpkgs.nixlore.dev>
References: <422100@nixpkgs.nixlore.dev> <422100.patch.e08918b3d744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422100#discussion_r2218957972
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ei/eigenwallet/package.nix b/pkgs/by-name/ei/eigenwallet/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +    webkitgtk_4_1
> +    gtk3
> +  ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/bin

```suggestion
    mkdir -p $out
```
