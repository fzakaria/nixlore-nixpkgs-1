From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dmt-core: add ngi team
Date: Wed, 09 Jul 2025 11:18:39 +0000
Message-ID: <423104.rc2194756427@nixpkgs.nixlore.dev>
In-Reply-To: <423104.patch.7eeac86de8d2@nixpkgs.nixlore.dev>
References: <423104@nixpkgs.nixlore.dev> <423104.patch.7eeac86de8d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423104#discussion_r2194756427
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dmt-core/default.nix b/pkgs/development/python-modules/dmt-core/default.nix
> @@ -71,6 +72,8 @@ buildPythonPackage rec {
>      "verilogae"
>    ];
>  
> +  passthru.updateScript = nix-update-script { };

An explicit update script shouldn't be needed now that https://github.com/ngi-nix/ngipkgs/issues/1326 is resolved.
