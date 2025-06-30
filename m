From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jib-cli: init at 0.13.0
Date: Mon, 30 Jun 2025 09:52:25 +0000
Message-ID: <421200.rc2174683385@nixpkgs.nixlore.dev>
In-Reply-To: <421200.r2970597594@nixpkgs.nixlore.dev>
References: <421200@nixpkgs.nixlore.dev> <421200.r2970597594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421200#discussion_r2174683385
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/jib-cli/default.nix b/pkgs/build-support/jib-cli/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  installPhase = ''
> +    
> +        mkdir -p $out/bin
> +        unzip $src
> +        chmod +x jib-0.13.0/bin/jib
> +        mv jib-0.13.0/bin/jib $out/bin/
> +  '';

Why not build it from source? The source is under a free license
