From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gnupatch: 2.7.6 -> 2.7.6-unstable-2024-08-25
Date: Wed, 04 Sep 2024 18:29:11 +0000
Message-ID: <337961.rc1744246678@nixpkgs.nixlore.dev>
In-Reply-To: <337961.patch.f9ec0cf7aa26@nixpkgs.nixlore.dev>
References: <337961@nixpkgs.nixlore.dev> <337961.patch.f9ec0cf7aa26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337961#discussion_r1744246678
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/linux/default.nix b/pkgs/stdenv/linux/default.nix
> @@ -624,7 +633,7 @@ in
>  
>        shell = cc.shell;
>  
> -      inherit (prevStage.stdenv) fetchurlBoot;
> +      inherit fetchurlBoot;

Why did this need to change?
