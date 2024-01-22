From: "ludat" <ludat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mouse-actions: init at 0.4.4
Date: Mon, 22 Jan 2024 07:12:07 +0000
Message-ID: <265056.rc1461428453@nixpkgs.nixlore.dev>
In-Reply-To: <265056.rc1461311916@nixpkgs.nixlore.dev>
References: <265056@nixpkgs.nixlore.dev> <265056.rc1461311916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265056#discussion_r1461428453
X-GitHub-Login: ludat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/mouse-actions/package.nix b/pkgs/by-name/mo/mouse-actions/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  cargoHash = "sha256-5SUVZlrXIPtlu9KBzucZDCp5t5t8Z4/Nfht2Pw5agVI=";
> +
> +  buildInputs = [
> +    libX11
> +    libXi
> +    libXtst
> +    libevdev
> +  ];

the author mentions that mac _should_ work but it looks like they don't have a mac machine to test so I wouldn't be so sure about it.

> ## Platform compatibility
> I only tested it on Linux + X11 and Linux + Wayland, but it should work on Mac, Windows.
