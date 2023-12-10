From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] passmark-performancetest: init at 11.0.1002
Date: Sun, 10 Dec 2023 23:35:42 +0000
Message-ID: <261158.rc1421839185@nixpkgs.nixlore.dev>
In-Reply-To: <261158@nixpkgs.nixlore.dev>
References: <261158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261158#discussion_r1421839185
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/passmark-performancetest/default.nix b/pkgs/tools/misc/passmark-performancetest/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +
> +  buildInputs = [
> +    stdenv.cc.cc.lib
> +    curl
> +    ncurses5
> +  ];
> +
> +  unpackPhase = "unzip $src";

This shouldn't be necessary.
