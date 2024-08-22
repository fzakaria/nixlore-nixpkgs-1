From: "pelikanade" <pelikanade@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sqlitestudio: init at 3.4.4
Date: Thu, 22 Aug 2024 09:22:34 +0000
Message-ID: <336505.rc1726686698@nixpkgs.nixlore.dev>
In-Reply-To: <336505.patch.f92d7e0351d7@nixpkgs.nixlore.dev>
References: <336505@nixpkgs.nixlore.dev> <336505.patch.f92d7e0351d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336505#discussion_r1726686698
X-GitHub-Login: pelikanade
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sq/sqlitestudio/package.nix b/pkgs/by-name/sq/sqlitestudio/package.nix
> @@ -0,0 +1,81 @@
> [...]
> +      qtsvg
> +    ]
> +    ++ [
> +      readline
> +      tcl
> +    ];
> +
> +  qmakeFlags = [ "../../SQLiteStudio3" ];

According to build instructions [here](https://github.com/pawelsalawa/sqlitestudio/wiki/Instructions_for_compilation_under_Linux#main-project) we need to run `qmake ../../SQLiteStudio3`.
