From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catppuccinifier-gui: init at 8.0.0
Date: Sat, 18 May 2024 14:10:36 +0000
Message-ID: <312665.rc1605795934@nixpkgs.nixlore.dev>
In-Reply-To: <312665@nixpkgs.nixlore.dev>
References: <312665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312665#discussion_r1605795934
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/catppuccinifier/package.nix b/pkgs/by-name/ca/catppuccinifier/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +    ];
> +
> +    meta = {
> +      description = "Apply catppuccin flavors to your wallpapers";
> +      homepage = "https://github.com/lighttigerXIV/catppuccinifier";
> +      maintainers = with lib.maintainers; [isabelroses];
> +      platforms = lib.platforms.linux;
> +      mainProgram = "catppuccinifier";

```suggestion
      mainProgram = "catppuccinifier";
      sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
```
