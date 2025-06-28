From: "vasi" <vasi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] switcheroo-control: fix gobject introspection error
Date: Sat, 28 Jun 2025 23:28:57 +0000
Message-ID: <375411.rc2173552293@nixpkgs.nixlore.dev>
In-Reply-To: <375411.rc2120905978@nixpkgs.nixlore.dev>
References: <375411@nixpkgs.nixlore.dev> <375411.rc2120905978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375411#discussion_r2173552293
X-GitHub-Login: vasi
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

As I mentioned above, I'm no longer able to test changes here, sorry. Try a new PR?
