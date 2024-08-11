From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wlx-overlay-s: 0.4.3 -> 0.4.4
Date: Sun, 11 Aug 2024 15:34:46 +0000
Message-ID: <333924.rc1713009444@nixpkgs.nixlore.dev>
In-Reply-To: <333924.patch.41908b4abb51@nixpkgs.nixlore.dev>
References: <333924@nixpkgs.nixlore.dev> <333924.patch.41908b4abb51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333924#discussion_r1713009444
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wl/wlx-overlay-s/package.nix b/pkgs/by-name/wl/wlx-overlay-s/package.nix
> @@ -1,34 +1,35 @@
> [...]
> +  pipewire,
> +  pkg-config,
> +  pulseaudio,
> +  shaderc,
> +  testers,
> +  wayland,
> +  wlx-overlay-s,
> +  xorg,

```suggestion
    libX11,
    libXext,
    libXrandr,
```
