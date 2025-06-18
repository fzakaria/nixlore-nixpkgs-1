From: "mhemeryck" <mhemeryck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] structurizr-cli: init at 2025.05.28
Date: Wed, 18 Jun 2025 07:12:34 +0000
Message-ID: <417630.rc2153823813@nixpkgs.nixlore.dev>
In-Reply-To: <417630.rc2153060836@nixpkgs.nixlore.dev>
References: <417630@nixpkgs.nixlore.dev> <417630.rc2153060836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417630#discussion_r2153823813
X-GitHub-Login: mhemeryck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/structurizr/package.nix b/pkgs/by-name/st/structurizr/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +  nativeBuildInputs = [ unzip ];
> +  buildInputs = [ jre ];
> +
> +  installPhase = ''
> +    # unzip
> +    mkdir -p $out/bin
> +    unzip $src -d tmp

I did end up using `fetchzip`.
