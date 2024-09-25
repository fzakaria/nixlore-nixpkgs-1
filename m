From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] apotris: init at 4.1.0
Date: Wed, 25 Sep 2024 12:59:34 +0000
Message-ID: <344427.rc1775186109@nixpkgs.nixlore.dev>
In-Reply-To: <344427.patch.e56f2b60dcae@nixpkgs.nixlore.dev>
References: <344427@nixpkgs.nixlore.dev> <344427.patch.e56f2b60dcae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344427#discussion_r1775186109
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apotris/package.nix b/pkgs/by-name/ap/apotris/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +      amount of customization so that you can tailor the game to your
> +      preferences!
> +    '';
> +    homepage = "https://gitea.com/akouzoukos/apotris";
> +    license = lib.licenses.agpl3Only;
> +    maintainers = with lib.maintainers; [ oluceps ];
> +    mainProgram = "apotris";
> +    platforms = lib.platforms.all;

```suggestion
    inherit (SDL2.meta) platforms;
```

Just to be accurate.
