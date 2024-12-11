From: "gbtb" <gbtb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webtunnel: init at 0-unstable-2024-07-06
Date: Wed, 11 Dec 2024 19:39:07 +0000
Message-ID: <364317.rc1880807554@nixpkgs.nixlore.dev>
In-Reply-To: <364317.rc1880767814@nixpkgs.nixlore.dev>
References: <364317@nixpkgs.nixlore.dev> <364317.rc1880767814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364317#discussion_r1880807554
X-GitHub-Login: gbtb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/webtunnel/package.nix b/pkgs/by-name/we/webtunnel/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Pluggable Transport based on HTTP Upgrade(HTTPT)";
> +    homepage = "https://community.torproject.org/relay/setup/webtunnel/";
> +    maintainers = with maintainers; [ gbtb ];
> +    license = licenses.mit;
> +    platforms = platforms.linux;
> +  };

I don't mind changing it the way you suggest, but I wonder what's the reasoning behind it? Is it pure stylistic preference?
