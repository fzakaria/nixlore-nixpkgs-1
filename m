From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] njq: init at 0.0.3.1
Date: Fri, 30 May 2025 21:07:55 +0000
Message-ID: <412433.rc2116653607@nixpkgs.nixlore.dev>
In-Reply-To: <412433.rc2116426358@nixpkgs.nixlore.dev>
References: <412433@nixpkgs.nixlore.dev> <412433.rc2116426358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412433#discussion_r2116653607
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nj/njq/package.nix b/pkgs/by-name/nj/njq/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  '';
> +
> +  cargoLock = {
> +    lockFile = ./Cargo.lock;
> +    outputHashes = {
> +      "snix-eval-0.1.0" = "sha256-ciBpaYvwcjJ1YN2dc6xyQVebsERIKZ+p2q+xs6sO+CE=";
> +    };
> +  };

Yeah. I understand. We just prefer the in repo ones because we are trying to remove bloated and disk-heavy lock files from Nixpkgs.
