From: "pelikanade" <pelikanade@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sqlitestudio: init at 3.4.4
Date: Wed, 11 Sep 2024 01:48:27 +0000
Message-ID: <336505.rc1753004860@nixpkgs.nixlore.dev>
In-Reply-To: <336505.rc1752016020@nixpkgs.nixlore.dev>
References: <336505@nixpkgs.nixlore.dev> <336505.rc1752016020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336505#discussion_r1753004860
X-GitHub-Login: pelikanade
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sq/sqlitestudio/package.nix b/pkgs/by-name/sq/sqlitestudio/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +      categories = [ "Development" ];
> +    })
> +  ];
> +
> +  preConfigure = ''
> +    mkdir -p output/build
> +    cd output/build
> +  '';

Yes indeed, this is not necessary and has been removed.
`qmakeFlags` and `postInstall` instructions has been modified accordingly. Thank you!
