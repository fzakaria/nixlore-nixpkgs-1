From: "Demine0" <Demine0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] tplay: init at 0.45
Date: Tue, 07 Nov 2023 21:13:12 +0000
Message-ID: <266041.rc1385592850@nixpkgs.nixlore.dev>
In-Reply-To: <266041.rc1385531709@nixpkgs.nixlore.dev>
References: <266041@nixpkgs.nixlore.dev> <266041.rc1385531709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266041#discussion_r1385592850
X-GitHub-Login: Demine0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tp/tplay/package.nix b/pkgs/by-name/tp/tplay/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +  env.LIBCLANG_PATH = "${libclang.lib}/lib";
> +
> +  meta = {
> +    description = "Terminal Media Player";
> +    homepage = "https://github.com/maxcurzi/tplay";
> +    platforms = lib.platforms.linux;
> +    license = with lib.licenses; [ mit ];
> +    maintainers = with lib.maintainers; [  ];

I could do it, but I don't understand much about nix yet, much less nixpkgs.
I want to apply to become a maintainer in the near future.
