From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] guile-websocket: init at 0.2.0
Date: Tue, 11 Feb 2025 18:00:00 +0000
Message-ID: <381168.rc1951332931@nixpkgs.nixlore.dev>
In-Reply-To: <381168.patch.512644d83d4b@nixpkgs.nixlore.dev>
References: <381168@nixpkgs.nixlore.dev> <381168.patch.512644d83d4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381168#discussion_r1951332931
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gu/guile-websocket/package.nix b/pkgs/by-name/gu/guile-websocket/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +    guile
> +    guile-gnutls
> +  ];
> +  doCheck = true;
> +  makeFlags = [ "GUILE_AUTO_COMPILE=0" ];
> +
> +  meta = with lib; {
> +    description = "guile-websocket provides an implementation of the WebSocket protocol.";

would there happen to be a changelog?
