From: "3JlOy-PYCCKUi" <3JlOy-PYCCKUi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tplay: init at 0.4.5
Date: Wed, 08 Nov 2023 18:10:17 +0000
Message-ID: <266300.rc1387022664@nixpkgs.nixlore.dev>
In-Reply-To: <266300.rc1386964900@nixpkgs.nixlore.dev>
References: <266300@nixpkgs.nixlore.dev> <266300.rc1386964900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266300#discussion_r1387022664
X-GitHub-Login: 3JlOy-PYCCKUi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tp/tplay/package.nix b/pkgs/by-name/tp/tplay/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +  env.LIBCLANG_PATH = "${libclang.lib}/lib";
> +
> +  meta = {
> +    description = "Terminal Media Player";
> +    homepage = "https://github.com/maxcurzi/tplay";
> +    platforms = lib.platforms.linux;
> +    license = with lib.licenses; [ mit ];
> +    maintainers = with lib.maintainers; [ demine ];

that's weird, considering I got exactly the opposite request from the nixpkgs commiter

https://github.com/NixOS/nixpkgs/pull/234680#discussion_r1208808893
