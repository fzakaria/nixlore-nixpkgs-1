From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] cp-p: init
Date: Wed, 22 Nov 2023 01:18:46 +0000
Message-ID: <269005.rc1401391792@nixpkgs.nixlore.dev>
In-Reply-To: <269005.rc1400957311@nixpkgs.nixlore.dev>
References: <269005@nixpkgs.nixlore.dev> <269005.rc1400957311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269005#discussion_r1401391792
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/cp-p/default.nix b/pkgs/tools/misc/cp-p/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    cp cp-p mv-p $out/bin/
> +  '';
> +
> +  meta = {
> +    homepage = "https://github.com/Naheel-Azawy/cp-p";
> +    description = "cp (and mv), with progress";
> +    license = with lib.licenses; [ gpl3Only ];
> +    maintainers = with lib.maintainers; [ ];

you must set yourself as maintainer when adding a new package
