From: "rjpcasalino" <rjpcasalino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Vym: update
Date: Sat, 13 Jan 2024 20:45:56 +0000
Message-ID: <277540.rc1451603830@nixpkgs.nixlore.dev>
In-Reply-To: <277540.patch.4f1186ef15c4@nixpkgs.nixlore.dev>
References: <277540@nixpkgs.nixlore.dev> <277540.patch.4f1186ef15c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277540#discussion_r1451603830
X-GitHub-Login: rjpcasalino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/vym/default.nix b/pkgs/applications/misc/vym/default.nix
> @@ -61,8 +65,8 @@ stdenv.mkDerivation (finalAttrs: {
>        drawn by hand or any drawing software vym offers much more features to
>        work with such maps.
>      '';
> -    license = licenses.gpl2Plus;
> -    maintainers = [ maintainers.AndersonTorres ];
> -    platforms = platforms.linux;
> +    license = with lib.licenses; [ gpl2Plus ];

Hi @AndersonTorres could you fill me in either with a link or comment why you're using `with` this way now?
