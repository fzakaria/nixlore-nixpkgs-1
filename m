From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lxgw-fusionkai: init at 24.134
Date: Sun, 01 Sep 2024 11:16:25 +0000
Message-ID: <335959.rc1740076332@nixpkgs.nixlore.dev>
In-Reply-To: <335959.patch.4c69704fadc2@nixpkgs.nixlore.dev>
References: <335959@nixpkgs.nixlore.dev> <335959.patch.4c69704fadc2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335959#discussion_r1740076332
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lx/lxgw-fusionkai/package.nix b/pkgs/by-name/lx/lxgw-fusionkai/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +    mv *.ttf $out/share/fonts/truetype
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/lxgw/FusionKai";
> +    description = "「缝合楷」：将「霞鹜文楷 GB」「芫荽」「Klee One」等字体相互合并制成的以各地字形为主的 Klee One 衍生字体。 ";

I don't remember seeing other instances of non-latin characters in description.
