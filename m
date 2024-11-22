From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qqmusic: init at 1.1.5
Date: Fri, 22 Nov 2024 07:58:59 +0000
Message-ID: <312961.rc1853432643@nixpkgs.nixlore.dev>
In-Reply-To: <312961.patch.e7ce805987b8@nixpkgs.nixlore.dev>
References: <312961@nixpkgs.nixlore.dev> <312961.patch.e7ce805987b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312961#discussion_r1853432643
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qq/qqmusic/package.nix b/pkgs/by-name/qq/qqmusic/package.nix
> @@ -0,0 +1,138 @@
> [...]
> +# Mostly based on qqmusic-bin package from AUR:
> +# https://aur.archlinux.org/packages/qqmusic-bin
> +################################################################################
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "qqmusic";
> +  version = "1.1.7";
> +  src = fetchurl {
> +    url = "https://dldir1.qq.com/music/clntupate/linux/qqmusic_1.1.7_amd64.deb";

```suggestion
    url = "https://dldir1.qq.com/music/clntupate/linux/qqmusic_${finalAttrs.version}_amd64.deb";
```
