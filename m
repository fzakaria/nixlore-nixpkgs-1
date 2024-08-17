From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] iio-hyprland: init at 0-unstable-2024-07-24; nixos/iio-hyprland: init module
Date: Sat, 17 Aug 2024 19:36:19 +0000
Message-ID: <296607.rc1720823266@nixpkgs.nixlore.dev>
In-Reply-To: <296607.rc1619762411@nixpkgs.nixlore.dev>
References: <296607@nixpkgs.nixlore.dev> <296607.rc1619762411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296607#discussion_r1720823266
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyprland-iio/package.nix b/pkgs/by-name/hy/hyprland-iio/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +
> +  patches = [
> +    # fix rotation of touch and tablet not working
> +    (fetchpatch {
> +      name = "keyword.patch";
> +      url = "https://github.com/JeanSchoeller/iio-hyprland/commit/f13242bbdf4a0d062683bf23b2431bb72e2e6ab9.diff";
> +      hash = "sha256-lp5wmvL+F209FAdEdrmvPkYWi2ZzJq+2jrpGdFlolqQ=";
> +    })

https://github.com/JeanSchoeller/iio-hyprland/pull/14 got merged a while ago, so let's move to the latest unstable commit.
