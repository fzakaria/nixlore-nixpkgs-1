From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bluebubbles-server: init at 1.9.9
Date: Wed, 18 Jun 2025 09:22:28 +0000
Message-ID: <414528.rc2154113062@nixpkgs.nixlore.dev>
In-Reply-To: <414528.patch.0a06940cb421@nixpkgs.nixlore.dev>
References: <414528@nixpkgs.nixlore.dev> <414528.patch.0a06940cb421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414528#discussion_r2154113062
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/bluebubbles-server/package.nix b/pkgs/by-name/bl/bluebubbles-server/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  '';
> +
> +  meta = {
> +    description = "Server for the BlueBubbles messaging app";
> +    homepage = "https://github.com/BlueBubblesApp/bluebubbles-server";
> +    license = lib.licenses.asl20;
> +    maintainers = with lib.maintainers; [ zacharyweiss ];
> +    platforms = lib.platforms.darwin;

```suggestion
    platforms = lib.platforms.darwin;
    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
```
