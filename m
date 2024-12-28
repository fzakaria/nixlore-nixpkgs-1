From: "steeleduncan" <steeleduncan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kakasi: avoid an implicit declaration of `exit`
Date: Sat, 28 Dec 2024 20:22:57 +0000
Message-ID: <368909.rc1898985284@nixpkgs.nixlore.dev>
In-Reply-To: <368909.r2524799245@nixpkgs.nixlore.dev>
References: <368909@nixpkgs.nixlore.dev> <368909.r2524799245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368909#discussion_r1898985284
X-GitHub-Login: steeleduncan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kakasi/avoid-an-implicit-declaration-of-exit.patch b/pkgs/by-name/ka/kakasi/avoid-an-implicit-declaration-of-exit.patch
> @@ -0,0 +1,26 @@
> +From 9d66aa1f2797f70701bd601c4565043bc4333ebb Mon Sep 17 00:00:00 2001

I believe the header should be removed, especially the part with identifying information

Maybe keep the launchpad link next to the path in the `package.nix`?
