From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] colorgrind: init at 0-unstable-2016-07-05
Date: Wed, 12 Jun 2024 10:04:15 +0000
Message-ID: <319261.rc1636182964@nixpkgs.nixlore.dev>
In-Reply-To: <319261.rc1636045636@nixpkgs.nixlore.dev>
References: <319261@nixpkgs.nixlore.dev> <319261.rc1636045636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319261#discussion_r1636182964
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/colorgrind/package.nix b/pkgs/by-name/co/colorgrind/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +    repo = "colorgrind";
> +    rev = "6b68367c9713075a40c6719cb24217e9437ffa74";
> +    hash = "sha256-KVR2IeoAkaTXDjEndPvrKUzOf4Zkha20vcH4TTJqXfM=";
> +  };
> +
> +  installPhase =
> +    let
> +      perl' = perl.withPackages (ps: [ ps.TermANSIColor ]);

Apparently `Term::ANSIColor` is a part of Perl itself since 5.26. Learning something new everyday
