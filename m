From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tt-metal: init at 0.59.1
Date: Thu, 03 Jul 2025 16:19:19 +0000
Message-ID: <421169.rc2183193028@nixpkgs.nixlore.dev>
In-Reply-To: <421169.rc2183079246@nixpkgs.nixlore.dev>
References: <421169@nixpkgs.nixlore.dev> <421169.rc2183079246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421169#discussion_r2183193028
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tt/tt-metal/package.nix b/pkgs/by-name/tt/tt-metal/package.nix
> @@ -0,0 +1,124 @@
> [...]
> +  '';
> +
> +  preInstall = ''
> +    mkdir -p $out/include
> +    cp -r ../build/_deps/tt-logger-src/include/tt-logger $out/include/tt-logger
> +  '';
> +
> +  postInstall = ''

I've fixed the pkg-config file that was broken.
