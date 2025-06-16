From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nipap: init at v0.32.7
Date: Mon, 16 Jun 2025 22:21:59 +0000
Message-ID: <417076.rc2150993895@nixpkgs.nixlore.dev>
In-Reply-To: <417076.rc2149093914@nixpkgs.nixlore.dev>
References: <417076@nixpkgs.nixlore.dev> <417076.rc2149093914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417076#discussion_r2150993895
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2511.section.md b/doc/release-notes/rl-2511.section.md
> @@ -9,6 +9,8 @@
>    and newer series. However, embedded chips without LSX (Loongson SIMD eXtension), such as 2K0300 SoC, are not
>    supported. `pkgsCross.loongarch64-linux-embedded` can be used to build software and systems for these platforms.
>  
> +- `nipap`: Created a new package and NixOS modules (`services.nipap`) for [NIPAP](https://spritelink.github.io/NIPAP/), the Neat IP Address Planner.

D'oh, I'm an idiot.
