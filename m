From: "DSeeLP" <DSeeLP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] finamp: init at 0.9.8-beta
Date: Mon, 27 May 2024 18:52:30 +0000
Message-ID: <315139.rc1616327525@nixpkgs.nixlore.dev>
In-Reply-To: <315139.rc1616271417@nixpkgs.nixlore.dev>
References: <315139@nixpkgs.nixlore.dev> <315139.rc1616271417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315139#discussion_r1616327525
X-GitHub-Login: DSeeLP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/finamp/package.nix b/pkgs/by-name/fi/finamp/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "A Jellyfin music client for mobile and desktop";
> +    homepage = "https://github.com/jmshrv/finamp";
> +    license = licenses.mpl20;
> +    platforms = platforms.linux;
> +    mainProgram = "finamp";
> +    maintainers = with lib.maintainers; [ dseelp ];

I did the 1. thing
