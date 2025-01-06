From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sly: 0.4.0 -> 1.0.0
Date: Mon, 06 Jan 2025 03:09:16 +0000
Message-ID: <371177.rc1903606392@nixpkgs.nixlore.dev>
In-Reply-To: <371177.rc1903606284@nixpkgs.nixlore.dev>
References: <371177@nixpkgs.nixlore.dev> <371177.rc1903606284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371177#discussion_r1903606392
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sl/sly/update.sh b/pkgs/by-name/sl/sly/update.sh
> @@ -0,0 +1,20 @@
> +#!/usr/bin/env nix-shell

it breaks because I use it's src in the python packages as it's all in the same repo
