From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] adminer: 5.0.5 -> 5.1.0
Date: Fri, 28 Mar 2025 20:42:09 +0000
Message-ID: <394046.rc2019325680@nixpkgs.nixlore.dev>
In-Reply-To: <394046.rc2019325029@nixpkgs.nixlore.dev>
References: <394046@nixpkgs.nixlore.dev> <394046.rc2019325029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394046#discussion_r2019325680
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ad/adminer/package.nix b/pkgs/by-name/ad/adminer/package.nix
> @@ -23,6 +23,11 @@ stdenv.mkDerivation (finalAttrs: {
>      unzip
>    ];
>  
> +  # Patch composer.json by inserting a "version" field using the derivation’s version.
> +  patchPhase = ''

Though in this case I would probably ignore the warning.
