From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mesa: 23.1.7 -> 23.3.1, bump patches
Date: Thu, 14 Dec 2023 10:52:40 +0000
Message-ID: <274177.rc1426559715@nixpkgs.nixlore.dev>
In-Reply-To: <274177.patch.abd1d7f93319@nixpkgs.nixlore.dev>
References: <274177@nixpkgs.nixlore.dev> <274177.patch.abd1d7f93319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274177#discussion_r1426559715
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mesa/opencl.patch b/pkgs/development/libraries/mesa/opencl.patch
> @@ -1,8 +1,20 @@
> +From 1036468423866fed446a8ede3ed65b865134050b Mon Sep 17 00:00:00 2001
> +From: Cole Mickens <cole.mickens@gmail.com>
> +Date: Sun, 5 Nov 2023 17:26:17 -0500
> +Subject: [PATCH] opencl.patch

If there's no description, we should keep this as a diff rather than introduce all the extra noise.
