From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] navicat-premium: init at 17.1.6
Date: Wed, 27 Nov 2024 21:19:29 +0000
Message-ID: <344796.rc1861256323@nixpkgs.nixlore.dev>
In-Reply-To: <344796.patch.a489be62149d@nixpkgs.nixlore.dev>
References: <344796@nixpkgs.nixlore.dev> <344796.patch.a489be62149d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344796#discussion_r1861256323
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/navicat-premium/package.nix b/pkgs/by-name/na/navicat-premium/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  meta = {
> +    homepage = "https://www.navicat.com/products/navicat-premium";
> +    description = "Database development tool that allows you to simultaneously connect to many databases";
> +    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
> +    license = lib.licenses.unfree;
> +    maintainers = with lib.maintainers; [ aucub ];
> +    platforms = [ "x86_64-linux" ];

```suggestion
    platforms = [ "x86_64-linux" ];
    mainProgram = "navicat-premium";
```
(actually this might be set by the appimage wrapper automatically)
