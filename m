From: "hustlerone" <hustlerone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix kmscon module
Date: Sat, 03 Jan 2026 09:30:49 +0000
Message-ID: <391574.rc2658823925@nixpkgs.nixlore.dev>
In-Reply-To: <391574.rc2658681598@nixpkgs.nixlore.dev>
References: <391574@nixpkgs.nixlore.dev> <391574.rc2658681598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391574#discussion_r2658823925
X-GitHub-Login: hustlerone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/ttys/kmscon.nix b/nixos/modules/services/ttys/kmscon.nix
> @@ -34,6 +33,8 @@ in
>          It supports a richer feature set than the standard linux console VT,
>          including full unicode support, and when the video card supports drm
>          should be much faster
> +
> +        **Your agetty configuration carries over here.**

i'm not sure how to re-word it without tearing the whole text down.

Basically, your agetty configuration also carries over here
