From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arduino-ide: Init at 2.2.1
Date: Thu, 07 Dec 2023 01:22:14 +0000
Message-ID: <272554.rc1418184565@nixpkgs.nixlore.dev>
In-Reply-To: <272554.patch.0df63f75c23a@nixpkgs.nixlore.dev>
References: <272554@nixpkgs.nixlore.dev> <272554.patch.0df63f75c23a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272554#discussion_r1418184565
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/arduino-ide/package.nix b/pkgs/by-name/ar/arduino-ide/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +    install -Dm444 ${appimageContents}/${pname}.desktop -t $out/share/applications/
> +    install -Dm444 ${appimageContents}/${pname}.png -t $out/share/pixmaps/
> +  '';
> +
> +  extraPkgs = pkgs: with pkgs; [ libsecret ];
> +
> +  meta = with lib; {
> +    description = "Open-source electronics prototyping platform";

set sourceProvenance
