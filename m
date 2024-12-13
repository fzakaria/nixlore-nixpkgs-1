From: "steeleduncan" <steeleduncan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] betterdisplaycli: init at v1.0.1
Date: Fri, 13 Dec 2024 09:54:43 +0000
Message-ID: <364804.rc1883664263@nixpkgs.nixlore.dev>
In-Reply-To: <364804.patch.0744bc190c01@nixpkgs.nixlore.dev>
References: <364804@nixpkgs.nixlore.dev> <364804.patch.0744bc190c01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364804#discussion_r1883664263
X-GitHub-Login: steeleduncan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/betterdisplaycli/package.nix b/pkgs/by-name/be/betterdisplaycli/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +  meta = {
> +    description = "Simple CLI access for BetterDisplay";
> +    homepage = "https://github.com/waydabber/betterdisplaycli";
> +    license = lib.licenses.mit;
> +    mainProgram = "betterdisplaycli";
> +    maintainers = [ ];
> +    platforms = [ "aarch64-darwin" ];

Does this work on intel? If so `platforms = lib.platforms.darwin` would be a better option

Ofborg will run the build if you don't have an intel machine to test on
