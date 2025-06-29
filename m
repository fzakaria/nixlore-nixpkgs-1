From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] switcheroo-control: fix gobject introspection error
Date: Sun, 29 Jun 2025 17:55:40 +0000
Message-ID: <375411.rc2173845625@nixpkgs.nixlore.dev>
In-Reply-To: <375411.rc2120905978@nixpkgs.nixlore.dev>
References: <375411@nixpkgs.nixlore.dev> <375411.rc2120905978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375411#discussion_r2173845625
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/switcheroo-control/package.nix b/pkgs/by-name/sw/switcheroo-control/package.nix
> @@ -28,6 +29,7 @@ python3Packages.buildPythonApplication rec {
>      ninja
>      meson
>      pkg-config
> +    wrapGAppsNoGuiHook
>    ];

I tested, and it works... Could you just merge the changes?
