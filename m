From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proxyman: init at 3.1.0
Date: Mon, 09 Jun 2025 05:54:27 +0000
Message-ID: <415135.rc2135076656@nixpkgs.nixlore.dev>
In-Reply-To: <415135.patch.de26efe653f8@nixpkgs.nixlore.dev>
References: <415135@nixpkgs.nixlore.dev> <415135.patch.de26efe653f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415135#discussion_r2135076656
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proxyman/package.nix b/pkgs/by-name/pr/proxyman/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +    install -Dm444 ${appimageContents}/proxyman.desktop -t $out/share/applications
> +    install -Dm444 ${appimageContents}/proxyman.png -t $out/share/pixmaps
> +    substituteInPlace $out/share/applications/proxyman.desktop \
> +      --replace 'Exec=AppRun' "Exec=$out/bin/${pname} --"
> +  '';
> +
> +  meta = {
> +    description = "Proxyman enables developers to capture, inspect, and manipulate HTTP(s) requests/responses with ease.";

```suggestion
    description = "Capture, inspect, and manipulate HTTP(s) requests/responses with ease";
```

https://github.com/NixOS/nixpkgs/tree/master/pkgs#meta-attributes
