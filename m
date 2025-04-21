From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] dleyna: 0.7.0 -> 0.8.3
Date: Mon, 21 Apr 2025 10:53:23 +0000
Message-ID: <400157.rc2052256313@nixpkgs.nixlore.dev>
In-Reply-To: <400157.patch.562172f0bad1@nixpkgs.nixlore.dev>
References: <400157@nixpkgs.nixlore.dev> <400157.patch.562172f0bad1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400157#discussion_r2052256313
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dl/dleyna/package.nix b/pkgs/by-name/dl/dleyna/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +    sphinx
> +    pkg-config
> +  ];
> +
> +  buildInputs = [
> +    gupnp_1_6
> +    gupnp-av
> +    gupnp-dlna

We prefer listing direct dependencies explicitly:

https://gitlab.gnome.org/World/dLeyna/-/blob/d20a8f008ad39f1d0bfe274295deececebeb24de/meson.build#L87-95

```suggestion
    gupnp-dlna
    gssdp_1_6
    libsoup_3
    libxml2
```
