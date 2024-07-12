From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unilang: init at 0.13
Date: Fri, 12 Jul 2024 13:19:59 +0000
Message-ID: <326527.rc1675894584@nixpkgs.nixlore.dev>
In-Reply-To: <326527.patch.f4dc4ddaa805@nixpkgs.nixlore.dev>
References: <326527@nixpkgs.nixlore.dev> <326527.patch.f4dc4ddaa805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326527#discussion_r1675894584
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/unilang/package.nix b/pkgs/by-name/un/unilang/package.nix
> @@ -0,0 +1,90 @@
> [...]
> +      stdenv.cc.cc.lib
> +    ];
> +  in [
> +    "--suffix LD_LIBRARY_PATH : ${runtimeLibPath}"
> +  ];
> +
> +  doCheck = true;
> +  preCheck = ''

Again, postPatch
