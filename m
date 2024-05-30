From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] av1an: init at 0.4.2
Date: Thu, 30 May 2024 18:55:53 +0000
Message-ID: <292948.rc1621293739@nixpkgs.nixlore.dev>
In-Reply-To: <292948.patch.767cf0c71478@nixpkgs.nixlore.dev>
References: <292948@nixpkgs.nixlore.dev> <292948.patch.767cf0c71478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292948#discussion_r1621293739
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/av/av1an/package.nix b/pkgs/by-name/av/av1an/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +  passthru = {
> +    # TODO: uncomment when upstream actually bumps CARGO_PKG_VERSION
> +    #tests.version = testers.testVersion {
> +    #  package = av1an;
> +    #  inherit (av1an-unwrapped) version;
> +    #};
> +
> +    updateScript = nix-update-script { };

This should go in `av1an-unwrapped`, it's not doing anything here.
