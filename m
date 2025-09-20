From: "griffi-gh" <griffi-gh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pixieditor: init at 2.0.1.14
Date: Sat, 20 Sep 2025 20:59:41 +0000
Message-ID: <420035.rc2365815556@nixpkgs.nixlore.dev>
In-Reply-To: <420035.rc2364021549@nixpkgs.nixlore.dev>
References: <420035@nixpkgs.nixlore.dev> <420035.rc2364021549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420035#discussion_r2365815556
X-GitHub-Login: griffi-gh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pixieditor/package.nix b/pkgs/by-name/pi/pixieditor/package.nix
> @@ -0,0 +1,184 @@
> [...]
> +      src/PixiEditor.Extensions.CommonApi/PixiEditor.Extensions.CommonApi.csproj
> +  '';
> +
> +  postInstall = ''
> +    install -Dm644 ${appSettings} $out/lib/pixieditor/appsettings.json;
> +
> +    install -Dm644 ${./mimeinfo.xml} $out/share/mime/packages/pixieditor.xml;
> +    install -Dm644 ../source/src/PixiEditor/Images/PixiEditorLogo.svg \

it does work tho? even tho i agree this is unnecessary verbosity
