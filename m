From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] teamviewer: 15.54.3 -> 15.61.3
Date: Mon, 27 Jan 2025 07:50:33 +0000
Message-ID: <377171.rc1930097379@nixpkgs.nixlore.dev>
In-Reply-To: <377171.patch.c10e0eb43ff3@nixpkgs.nixlore.dev>
References: <377171@nixpkgs.nixlore.dev> <377171.patch.c10e0eb43ff3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377171#discussion_r1930097379
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/remote/teamviewer/update-teamviewer.sh b/pkgs/applications/networking/remote/teamviewer/update-teamviewer.sh
> @@ -0,0 +1,7 @@
> +#! /usr/bin/env nix-shell
> +#! nix-shell update-shell.nix -i bash

why make it so complicated?
Could you not just do
`#!nix-shell -i bash -p nix-update curl`
