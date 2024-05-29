From: "Andy3153" <Andy3153@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hunspellDicts.ro-ro: init at 3.3.10
Date: Wed, 29 May 2024 23:52:53 +0000
Message-ID: <313374.rc1619598327@nixpkgs.nixlore.dev>
In-Reply-To: <313374.rc1619538983@nixpkgs.nixlore.dev>
References: <313374@nixpkgs.nixlore.dev> <313374.rc1619538983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313374#discussion_r1619598327
X-GitHub-Login: Andy3153
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/hunspell/dictionaries.nix b/pkgs/development/libraries/hunspell/dictionaries.nix
> @@ -967,4 +967,33 @@ rec {
> [...]
> +    };
> +
> +    nativeBuildInputs = [ unzip ];
> +    unpackCmd = ''
> +      unzip $src ${dictFileName}.aff ${dictFileName}.dic ${readmeFile} -d ${dictFileName}
> +    '';
> +
> +    meta = with lib; {

Sorry. I was unsure of the code principles, I just followed a couple of other dictionaries I saw in that file. I'll make my code work without it if is needed.
