From: "juliuskreutz" <juliuskreutz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zoho-mail-desktop: init at 1.7.1
Date: Fri, 24 Oct 2025 09:06:55 +0000
Message-ID: <364133.rc2459436068@nixpkgs.nixlore.dev>
In-Reply-To: <364133.rc2452852775@nixpkgs.nixlore.dev>
References: <364133@nixpkgs.nixlore.dev> <364133.rc2452852775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364133#discussion_r2459436068
X-GitHub-Login: juliuskreutz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zo/zoho-mail-desktop/package.nix b/pkgs/by-name/zo/zoho-mail-desktop/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +    mkdir -p $out/share/lib/${pname}
> +
> +    cp -r ${extracted}/usr/* $out/
> +    cp -r ${extracted}/{locales,resources} $out/share/lib/${pname}/
> +
> +    cp ${extracted}/${pname}.desktop $out/share/applications/
> +    substituteInPlace $out/share/applications/${pname}.desktop \
> +      --replace-fail 'Exec=AppRun' 'Exec=${pname}'

Also done. Will keep that in mind
