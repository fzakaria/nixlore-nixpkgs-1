From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sly: 0.4.0 -> 1.0.0
Date: Mon, 06 Jan 2025 03:08:55 +0000
Message-ID: <371177.rc1903606284@nixpkgs.nixlore.dev>
In-Reply-To: <371177@nixpkgs.nixlore.dev>
References: <371177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371177#discussion_r1903606284
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sl/sly/update.sh b/pkgs/by-name/sl/sly/update.sh
> @@ -0,0 +1,20 @@
> +#!/usr/bin/env nix-shell

you can copy the update logic of flet-client-flutter

this is the last bump try: https://r.ryantm.com/log/flet-client-flutter/2024-12-30.log

unfortunately the dependency thing breaks often on minors and I have to do manual intervention but it bumps fine with lockfile and stuff
