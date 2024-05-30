From: "Andy3153" <Andy3153@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hunspellDicts.ro-ro: init at 3.3.10
Date: Thu, 30 May 2024 10:03:07 +0000
Message-ID: <313374.rc1620403505@nixpkgs.nixlore.dev>
In-Reply-To: <313374.rc1619541594@nixpkgs.nixlore.dev>
References: <313374@nixpkgs.nixlore.dev> <313374.rc1619541594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313374#discussion_r1620403505
X-GitHub-Login: Andy3153
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/hunspell/dictionaries.nix b/pkgs/development/libraries/hunspell/dictionaries.nix
> @@ -967,4 +967,33 @@ rec {
> [...]
> +      unzip $src ${dictFileName}.aff ${dictFileName}.dic ${readmeFile} -d ${dictFileName}
> +    '';
> +
> +    meta = with lib; {
> +      description = "Hunspell dictionary for ${shortDescription} from rospell";
> +      homepage = "https://sourceforge.net/projects/rospell/";
> +      license = with lib.licenses; [ gpl2 lgpl21 mpl11 ];
> +      #maintainers = with maintainers; [ Andy3153 ];

Done: [b6c993a](https://github.com/NixOS/nixpkgs/pull/313374/commits/b6c993a72ca754df31ee7b6ebc369194a8391f36) and #315849
