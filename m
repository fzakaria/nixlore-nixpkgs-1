From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] marytts: init at 5.2.1-unstable-2024-10-09, nixos/marytts: init
Date: Thu, 07 Nov 2024 10:40:49 +0000
Message-ID: <351933.rc1832453897@nixpkgs.nixlore.dev>
In-Reply-To: <351933.r2420591014@nixpkgs.nixlore.dev>
References: <351933@nixpkgs.nixlore.dev> <351933.r2420591014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351933#discussion_r1832453897
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
> @@ -194,6 +194,8 @@
>  
>  - [tiny-dfr](https://github.com/WhatAmISupposedToPutHere/tiny-dfr), a dynamic function row daemon for the Touch Bar found on some Apple laptops. Available as [hardware.apple.touchBar.enable](options.html#opt-hardware.apple.touchBar.enable).
>  
> +- [MaryTTS](https://github.com/marytts/marytts), an open-source, multilingual text-to-speech synthesis system written in pure Java. Available as [services.marytts](options.html#opt-services.marytts).

I can't see where the merge conflict is but it's probably here.

Generally it's best to find a random part of the section to add the new item :slightly_smiling_face:
