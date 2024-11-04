From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.torch: unroll recursive git retrieval
Date: Mon, 04 Nov 2024 07:51:51 +0000
Message-ID: <277789.rc1827309591@nixpkgs.nixlore.dev>
In-Reply-To: <277789.patch.c243f041aa2b@nixpkgs.nixlore.dev>
References: <277789@nixpkgs.nixlore.dev> <277789.patch.c243f041aa2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277789#discussion_r1827309591
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch/default.nix b/pkgs/development/python-modules/torch/default.nix
> @@ -2,8 +2,12 @@
>    stdenv,
>    lib,
>    fetchFromGitHub,
> +  fetchFromGitLab,
> +  fetchFromGitea,

Gotta catch 'em all, I guess :smile:
