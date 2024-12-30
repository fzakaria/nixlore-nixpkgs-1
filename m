From: "fee1-dead" <fee1-dead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ecm: 7.0.4 -> 7.0.6
Date: Mon, 30 Dec 2024 04:16:41 +0000
Message-ID: <368938.rc1899263370@nixpkgs.nixlore.dev>
In-Reply-To: <368938.patch.c1c2771ac6ce@nixpkgs.nixlore.dev>
References: <368938@nixpkgs.nixlore.dev> <368938.patch.c1c2771ac6ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368938#discussion_r1899263370
X-GitHub-Login: fee1-dead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ec/ecm/package.nix b/pkgs/by-name/ec/ecm/package.nix
> @@ -4,22 +4,29 @@
>    fetchurl,
>    gmp,
>    m4,
> +  coreutils,

Was this used?
