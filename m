From: "kashw2" <kashw2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] parsify: init at 2.0.1
Date: Tue, 19 Dec 2023 22:33:25 +0000
Message-ID: <274845.rc1432000951@nixpkgs.nixlore.dev>
In-Reply-To: <274845.rc1431881439@nixpkgs.nixlore.dev>
References: <274845@nixpkgs.nixlore.dev> <274845.rc1431881439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274845#discussion_r1432000951
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/parsify/package.nix b/pkgs/by-name/pa/parsify/package.nix
> @@ -0,0 +1,26 @@
> +{ lib,
> +appimageTools,
> +fetchurl
> +}:

fixed in https://github.com/NixOS/nixpkgs/pull/274845/commits/82038709e94c983608708239f2b8ec82ed8b2532
