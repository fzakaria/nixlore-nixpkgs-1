From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oama: init at 0.14
Date: Tue, 20 Aug 2024 08:30:07 +0000
Message-ID: <335989.rc1722910209@nixpkgs.nixlore.dev>
In-Reply-To: <335989.rc1722737777@nixpkgs.nixlore.dev>
References: <335989@nixpkgs.nixlore.dev> <335989.rc1722737777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335989#discussion_r1722910209
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/oama/default.nix b/pkgs/tools/networking/oama/default.nix
> @@ -0,0 +1,97 @@
> [...]
> +    time
> +    twain
> +    unix
> +    utf8-string
> +    warp
> +    yaml
> +  ];
> +

The `haskellPackages` version of `mkDerivation` doesn't like that, and instead all the attributes that would normally go in `meta` go at the top level.
