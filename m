From: "ppom0" <ppom0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reaction: init at 1.3.0
Date: Sun, 11 Feb 2024 22:21:57 +0000
Message-ID: <272264.rc1485676377@nixpkgs.nixlore.dev>
In-Reply-To: <272264.rc1485095724@nixpkgs.nixlore.dev>
References: <272264@nixpkgs.nixlore.dev> <272264.rc1485095724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272264#discussion_r1485676377
X-GitHub-Login: ppom0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/reaction/package.nix b/pkgs/by-name/re/reaction/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +  };
> +
> +  ip46tables = stdenv.mkDerivation {
> +    inherit version src;
> +    pname = "ip46tables";
> +    buildPhase = ''
> +      gcc ip46tables.d/ip46tables.c -o ip46tables
> +    '';

Nice idea, thanks
