From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nabi: 1.0.0 -> 1.0.1
Date: Sun, 23 Mar 2025 15:29:52 +0000
Message-ID: <392355.rc2009146076@nixpkgs.nixlore.dev>
In-Reply-To: <392355.patch.cb034500d90d@nixpkgs.nixlore.dev>
References: <392355@nixpkgs.nixlore.dev> <392355.patch.cb034500d90d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392355#discussion_r2009146076
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/nabi/package.nix b/pkgs/by-name/na/nabi/package.nix
> @@ -1,34 +1,46 @@
> [...]
>      libhangul
>    ];
>  
> -  meta = with lib; {
> +  autoreconfPhase = ''
> +    patchShebangs ./autogen.sh
> +    ./autogen.sh
> +  '';

```suggestion
```
