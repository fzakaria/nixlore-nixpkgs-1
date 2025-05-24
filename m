From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] anki: add withAddons
Date: Sat, 24 May 2025 08:50:39 +0000
Message-ID: <404045.rc2105762391@nixpkgs.nixlore.dev>
In-Reply-To: <404045.patch.e9216c0d4cec@nixpkgs.nixlore.dev>
References: <404045@nixpkgs.nixlore.dev> <404045.patch.e9216c0d4cec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404045#discussion_r2105762391
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/anki/addons/default.nix b/pkgs/games/anki/addons/default.nix
> @@ -0,0 +1,186 @@
> [...]
> +      '';
> +      homepage = "https://github.com/lambdadog/passfail2";
> +      license = lib.licenses.gpl3;
> +      maintainers = with lib.maintainers; [ junestepp ];
> +    };
> +  });
> +
> +  recolor = anki-utils.buildAnkiAddon (finalAttrs: {

```suggestion
  recolor = buildAnkiAddon (finalAttrs: {
```
