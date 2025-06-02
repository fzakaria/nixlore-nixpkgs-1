From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] switcheroo-control: fix gobject introspection error
Date: Mon, 02 Jun 2025 10:47:45 +0000
Message-ID: <375411.rc2120772865@nixpkgs.nixlore.dev>
In-Reply-To: <375411.rc2009072712@nixpkgs.nixlore.dev>
References: <375411@nixpkgs.nixlore.dev> <375411.rc2009072712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375411#discussion_r2120772865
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

I am not sure exactly what changes you are after @FliegendeWurst, sorry, first time.
