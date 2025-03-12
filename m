From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flashspace: init at 2.3.29
Date: Wed, 12 Mar 2025 11:25:58 +0000
Message-ID: <382081.rc1991271391@nixpkgs.nixlore.dev>
In-Reply-To: <382081.patch.c26bf39dfb47@nixpkgs.nixlore.dev>
References: <382081@nixpkgs.nixlore.dev> <382081.patch.c26bf39dfb47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382081#discussion_r1991271391
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flashspace/package.nix b/pkgs/by-name/fl/flashspace/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  passthru.updateScript = gitUpdater {
> +    url = "https://github.com/wojciech-kulik/FlashSpace.git";
> +    rev-prefix = "v";
> +  };
> +
> +  meta = {
> +    license = lib.licenses.mit;
> +    homepage = "https://github.com/wojciech-kulik/FlashSpace";

Consider adding the change log
