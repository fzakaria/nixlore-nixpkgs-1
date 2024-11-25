From: "hustlerone" <hustlerone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [DRAFT] Bump unl0kr to 3.2.0
Date: Mon, 25 Nov 2024 20:42:40 +0000
Message-ID: <359105.rc1857321102@nixpkgs.nixlore.dev>
In-Reply-To: <359105.rc1857317918@nixpkgs.nixlore.dev>
References: <359105@nixpkgs.nixlore.dev> <359105.rc1857317918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359105#discussion_r1857321102
X-GitHub-Login: hustlerone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/unl0kr/package.nix b/pkgs/by-name/un/unl0kr/package.nix
> @@ -1,30 +1,33 @@
> [...]
> +  meson,
> +  ninja,
> +  pkg-config,
> +  scdoc,
>  }:
>  
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "unl0kr";

Buffybox is the suite, unl0kr is unl0kr still. Maybe buffybox-unl0kr? Although at that point might as well package bufyboard
