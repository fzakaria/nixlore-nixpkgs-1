From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: add withSystemd option
Date: Sun, 11 May 2025 08:23:55 +0000
Message-ID: <406099.rc2083450516@nixpkgs.nixlore.dev>
In-Reply-To: <406099.patch.4d9a63cbb0d3@nixpkgs.nixlore.dev>
References: <406099@nixpkgs.nixlore.dev> <406099.patch.4d9a63cbb0d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406099#discussion_r2083450516
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/zfs/generic.nix b/pkgs/os-specific/linux/zfs/generic.nix
> @@ -278,6 +281,7 @@ let
>          ) innerArgs;
>  
>          inherit tests;
> +        features = { inherit withSystemd; };

This looks like yet another undocumented, ad-hoc thing. I'm not sure if that's a nice idea tbh.
Also related: https://github.com/NixOS/nixpkgs/pull/405551#discussion_r2083273869
