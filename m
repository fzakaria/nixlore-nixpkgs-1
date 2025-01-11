From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.flax: disable failing tests on darwin
Date: Sat, 11 Jan 2025 21:17:05 +0000
Message-ID: <372122.rc1912238998@nixpkgs.nixlore.dev>
In-Reply-To: <372122@nixpkgs.nixlore.dev>
References: <372122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372122#discussion_r1912238998
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/numpyro/default.nix b/pkgs/development/python-modules/numpyro/default.nix
> @@ -1,5 +1,6 @@
>  {
>    lib,
> +  stdenv,

Oh please drop this.
