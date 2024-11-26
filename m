From: "jwillikers" <jwillikers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] {gst_all_1.*,python3Packages.gst-python}: 1.24.7 -> 1.24.9
Date: Tue, 26 Nov 2024 13:48:45 +0000
Message-ID: <358564.rc1858577163@nixpkgs.nixlore.dev>
In-Reply-To: <358564.rc1857709567@nixpkgs.nixlore.dev>
References: <358564@nixpkgs.nixlore.dev> <358564.rc1857709567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358564#discussion_r1858577163
X-GitHub-Login: jwillikers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gstreamer/viperfx/default.nix b/pkgs/development/libraries/gstreamer/viperfx/default.nix
> @@ -8,7 +8,7 @@
>  }:
>  stdenv.mkDerivation rec {
>    pname = "gst-plugins-viperfx";
> -  version = "unstable-2020-9-20";
> +  version = "1.24.9";

I should have noticed that didn't update the hash. I expected `nix-update` to throw in error in such a case, but it must not. I've dropped that, thanks!
