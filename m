From: "Andy3153" <Andy3153@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hunspellDicts.ro-ro: init at 3.3.10
Date: Wed, 29 May 2024 23:51:18 +0000
Message-ID: <313374.rc1619596892@nixpkgs.nixlore.dev>
In-Reply-To: <313374.rc1619541594@nixpkgs.nixlore.dev>
References: <313374@nixpkgs.nixlore.dev> <313374.rc1619541594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313374#discussion_r1619596892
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

I added that at first but then commented it out because I was unsure whether `maintainers` means package maintainers (me in this case) or maintainer of the program (where my package downloads from). If it means the first one, I'll uncomment that line.
