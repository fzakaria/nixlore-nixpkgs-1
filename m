From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fastfetch: 2.20.0 -> 2.21.0
Date: Mon, 05 Aug 2024 13:42:32 +0000
Message-ID: <332464.rc1704143132@nixpkgs.nixlore.dev>
In-Reply-To: <332464.patch.ca9a18769fe9@nixpkgs.nixlore.dev>
References: <332464@nixpkgs.nixlore.dev> <332464.patch.ca9a18769fe9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332464#discussion_r1704143132
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/fastfetch/package.nix b/pkgs/by-name/fa/fastfetch/package.nix
> @@ -65,79 +69,84 @@ stdenv'.mkDerivation (finalAttrs: {
> [...]
> +      ddcutil
> +      glib
> +      hwdata
> +      libdrm
> +      libpulseaudio
> +      libselinux
> +      libsepol
> +      networkmanager

```suggestion
```
