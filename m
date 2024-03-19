From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] iio-hyprland: init at 0-unstable-2024-07-24; nixos/iio-hyprland: init module
Date: Tue, 19 Mar 2024 14:23:35 +0000
Message-ID: <296607.rc1530477156@nixpkgs.nixlore.dev>
In-Reply-To: <296607.r1946265758@nixpkgs.nixlore.dev>
References: <296607@nixpkgs.nixlore.dev> <296607.r1946265758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296607#discussion_r1530477156
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyprland-iio/package.nix b/pkgs/by-name/hy/hyprland-iio/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +    owner = "JeanSchoeller";
> +    repo = "iio-hyprland";
> +    rev = "f31ee4109379ad7c3a82b1a0aef982769e482faf";
> +    hash = "sha256-P+m2OIVS8QSQmeVYVIgt2A6Q/I3zZX3bK9UNLyQtNOg=";
> +  };
> +
> +  patches = [
> +    (fetchpatch {

```suggestion
    # Fix rotation of touch and tablet not working
    (fetchpatch {
```
