From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lxgw-fusionkai: init at 24.134
Date: Sun, 01 Sep 2024 16:27:09 +0000
Message-ID: <335959.rc1740157885@nixpkgs.nixlore.dev>
In-Reply-To: <335959.patch.4c69704fadc2@nixpkgs.nixlore.dev>
References: <335959@nixpkgs.nixlore.dev> <335959.patch.4c69704fadc2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335959#discussion_r1740157885
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lx/lxgw-fusionkai/package.nix b/pkgs/by-name/lx/lxgw-fusionkai/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +    install -Dm644 *.ttf -t $out/share/fonts/truetype
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/lxgw/FusionKai";
> +    description = "A variant of the Klee One font, formed by merging LxgwWenkaiGB iansui Klee and others, emphasizing the glyphs from different regions.";

`description` should not start with the definite or an indefinite article (the "A"), and should not end with a period, and also be short, just one sentence. So what about `Simplified Chinese font derived from LXGW WenKai GB, iansui and Klee One`
