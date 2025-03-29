From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitmagnet: 0.9.5 -> 0.10.0
Date: Sat, 29 Mar 2025 08:01:12 +0000
Message-ID: <393985.rc2019748686@nixpkgs.nixlore.dev>
In-Reply-To: <393985.rc2018999244@nixpkgs.nixlore.dev>
References: <393985@nixpkgs.nixlore.dev> <393985.rc2018999244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393985#discussion_r2019748686
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitmagnet/package.nix b/pkgs/by-name/bi/bitmagnet/package.nix
> @@ -1,22 +1,22 @@
>  {
>    lib,
> -  buildGo122Module, # builds, but does not start on 1.23
> +  buildGo123Module,

Yup, let's move that override to all-packages.
