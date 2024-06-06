From: "michaelgrahamevans" <michaelgrahamevans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dewduct: init at 0.2.3
Date: Thu, 06 Jun 2024 18:10:26 +0000
Message-ID: <317265.rc1630004675@nixpkgs.nixlore.dev>
In-Reply-To: <317265.rc1628913553@nixpkgs.nixlore.dev>
References: <317265@nixpkgs.nixlore.dev> <317265.rc1628913553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317265#discussion_r1630004675
X-GitHub-Login: michaelgrahamevans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/dewduct/package.nix b/pkgs/by-name/de/dewduct/package.nix
> @@ -0,0 +1,94 @@
> [...]
> +    ln -s ${finalAttrs.desktopItem}/share/applications $out/share/
> +
> +    runHook postInstall
> +  '';
> +
> +  desktopItem = makeDesktopItem {
> +    name = finalAttrs.pname;
> +    exec = finalAttrs.pname;

Thanks for this :slightly_smiling_face:
