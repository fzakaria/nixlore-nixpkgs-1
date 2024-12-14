From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.nox: apply backport for wntrblm/nox#903
Date: Sat, 14 Dec 2024 22:17:28 +0000
Message-ID: <365251.rc1885407340@nixpkgs.nixlore.dev>
In-Reply-To: <365251.rc1885405300@nixpkgs.nixlore.dev>
References: <365251@nixpkgs.nixlore.dev> <365251.rc1885405300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365251#discussion_r1885407340
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nox/default.nix b/pkgs/development/python-modules/nox/default.nix
> @@ -13,6 +13,7 @@
>    tox,
>    uv,
>    virtualenv,
> +  fetchpatch,

that is true, as i was trying before to actually fetchpatch, ill give it a short force push
