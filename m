From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cyrus-imapd: init at 3.8.2
Date: Sun, 12 May 2024 07:15:09 +0000
Message-ID: <305538.rc1597568848@nixpkgs.nixlore.dev>
In-Reply-To: <305538.r2051302426@nixpkgs.nixlore.dev>
References: <305538@nixpkgs.nixlore.dev> <305538.r2051302426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305538#discussion_r1597568848
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cy/cyrus-imapd/cyrus-cli b/pkgs/by-name/cy/cyrus-imapd/cyrus-cli
> @@ -0,0 +1,77 @@
> +#!/usr/bin/env sh

So I gather this is the main output/executable of the package. Is this an entirely custom script, or is this sourced from upstream somewhere? It's not really clear.
