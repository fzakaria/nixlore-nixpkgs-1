From: "heisfer" <heisfer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wlinhibit: init
Date: Wed, 29 May 2024 22:03:55 +0000
Message-ID: <315728.rc1619523637@nixpkgs.nixlore.dev>
In-Reply-To: <315728.patch.8b9bc5beff4a@nixpkgs.nixlore.dev>
References: <315728@nixpkgs.nixlore.dev> <315728.patch.8b9bc5beff4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315728#discussion_r1619523637
X-GitHub-Login: heisfer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wl/wlinhibit/package.nix b/pkgs/by-name/wl/wlinhibit/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +    pkg-config
> +    wayland
> +    wayland-protocols
> +  ];
> +
> +  nativeBuildInputs = [];
> +
> +  meta = with lib; {

`with lib;` is antipattern. use lib.licenses etc
