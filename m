From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/maunium-stickerpicker: Init at master-2022-11-15
Date: Sat, 09 Nov 2024 13:59:43 +0000
Message-ID: <293520.rc1835387713@nixpkgs.nixlore.dev>
In-Reply-To: <293520.patch.18682920ced1@nixpkgs.nixlore.dev>
References: <293520@nixpkgs.nixlore.dev> <293520.patch.18682920ced1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293520#discussion_r1835387713
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/maunium-stickerpicker/package.nix b/pkgs/by-name/ma/maunium-stickerpicker/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +    cp -r web $out/web
> +    cp packs/* $out/web/packs
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/maunium/stickerpicker";
> +    description = "A fast and simple Matrix sticker picker widget. Tested on Element Web, Android & iOS.";
> +    license = licenses.agpl3;

this should be `agpl3Plus`, the build currently errors on this
