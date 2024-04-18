From: "nazarewk" <nazarewk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/hardware.display: init module
Date: Thu, 18 Apr 2024 12:39:36 +0000
Message-ID: <279789.rc1570651097@nixpkgs.nixlore.dev>
In-Reply-To: <279789.rc1570349060@nixpkgs.nixlore.dev>
References: <279789@nixpkgs.nixlore.dev> <279789.rc1570349060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279789#discussion_r1570651097
X-GitHub-Login: nazarewk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/linuxhw-edid-fetcher/package.nix b/pkgs/by-name/li/linuxhw-edid-fetcher/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +#   let
> +#     edids = (linuxhw-edid-fetcher.override {
> +#       displays = {
> +#         PG278Q_2014 = [ "PG278Q" "2014" ];
> +#       };
> +#     });
> +#   in
> +#     "${edids}/lib/firmware/edid/PG278Q_2014.bin";

actually I added (unnecessary) `2560x1440` to make it obvious `PG278Q_2014.bin` is derived from the object key, not a search path.
