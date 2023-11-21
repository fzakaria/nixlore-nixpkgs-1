From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cutter: use python 3.10
Date: Tue, 21 Nov 2023 01:35:24 +0000
Message-ID: <263951.rc1399929220@nixpkgs.nixlore.dev>
In-Reply-To: <263951.rc1384281741@nixpkgs.nixlore.dev>
References: <263951@nixpkgs.nixlore.dev> <263951.rc1384281741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263951#discussion_r1399929220
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/rizin/cutter.nix b/pkgs/development/tools/analysis/rizin/cutter.nix
> @@ -8,7 +8,7 @@
>  # buildInputs
>  , graphviz
>  , rizin
> -, python3
> +, python

I generally still expect `python` to mean "Python 2" in most cases, so imo this is a bad change
