From: "nazarewk" <nazarewk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/netmaker: init alongside it's dependencies
Date: Mon, 29 Jan 2024 14:39:16 +0000
Message-ID: <283768.rc1469689250@nixpkgs.nixlore.dev>
In-Reply-To: <283768.rc1469556086@nixpkgs.nixlore.dev>
References: <283768@nixpkgs.nixlore.dev> <283768.rc1469556086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283768#discussion_r1469689250
X-GitHub-Login: nazarewk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/netmaker/netmaker-generate-config.sh b/nixos/modules/services/networking/netmaker/netmaker-generate-config.sh
> @@ -0,0 +1,81 @@
> +#!/usr/bin/env bash

How else would I generate 2 passwords without putting them into the store?
