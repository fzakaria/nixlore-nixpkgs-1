From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opengist: 1.8.3 -> 1.8.4
Date: Wed, 18 Dec 2024 12:04:00 +0000
Message-ID: <365507.rc1890128091@nixpkgs.nixlore.dev>
In-Reply-To: <365507.patch.017403673630@nixpkgs.nixlore.dev>
References: <365507@nixpkgs.nixlore.dev> <365507.patch.017403673630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365507#discussion_r1890128091
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opengist/package.nix b/pkgs/by-name/op/opengist/package.nix
> @@ -7,29 +7,22 @@
>    moreutils,
>    jq,
>    git,
> +  stdenv,

Please, put `stdenv` at the top, right after `lib`.
