From: "stv0g" <stv0g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Add Chirpstack packages
Date: Fri, 19 Apr 2024 17:39:02 +0000
Message-ID: <298209.rc1572708172@nixpkgs.nixlore.dev>
In-Reply-To: <298209.rc1572678354@nixpkgs.nixlore.dev>
References: <298209@nixpkgs.nixlore.dev> <298209.rc1572678354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298209#discussion_r1572708172
X-GitHub-Login: stv0g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chirpstack-concentratord/package.nix b/pkgs/by-name/ch/chirpstack-concentratord/package.nix
> @@ -0,0 +1,130 @@
> [...]
> +      "-C"
> +      "libloragw"
> +    ];
> +
> +    preBuildPhases = [ "buildDeps" ];
> +
> +    installPhase = ''
> +      mkdir -p $out/{lib,include/libloragw-sx1302}

Fixed in ea05670e75d4
