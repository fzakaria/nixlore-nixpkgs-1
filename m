From: "paveloom" <paveloom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kakasi: avoid an implicit declaration of `exit`
Date: Sat, 28 Dec 2024 20:36:12 +0000
Message-ID: <368909.rc1898987609@nixpkgs.nixlore.dev>
In-Reply-To: <368909.rc1898985284@nixpkgs.nixlore.dev>
References: <368909@nixpkgs.nixlore.dev> <368909.rc1898985284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368909#discussion_r1898987609
X-GitHub-Login: paveloom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kakasi/avoid-an-implicit-declaration-of-exit.patch b/pkgs/by-name/ka/kakasi/avoid-an-implicit-declaration-of-exit.patch
> @@ -0,0 +1,26 @@
> +From 9d66aa1f2797f70701bd601c4565043bc4333ebb Mon Sep 17 00:00:00 2001

You mean, turn it into a diff? Why?
