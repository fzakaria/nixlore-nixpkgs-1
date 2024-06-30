From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fcitx5-pinyin-{minecraft,moegirl,zhwiki}: init
Date: Sun, 30 Jun 2024 15:17:56 +0000
Message-ID: <321149.rc1660200746@nixpkgs.nixlore.dev>
In-Reply-To: <321149.patch.2ce0bf0eb20a@nixpkgs.nixlore.dev>
References: <321149@nixpkgs.nixlore.dev> <321149.patch.2ce0bf0eb20a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321149#discussion_r1660200746
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fc/fcitx5-pinyin-minecraft/package.nix b/pkgs/by-name/fc/fcitx5-pinyin-minecraft/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +  '';
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Fcitx 5 pinyin dictionary from zh.minecraft.wiki";
> +    homepage = "https://github.com/oldherl/fcitx5-pinyin-minecraft";
> +    license = lib.licenses.unlicense;

```suggestion
    license = with lib.licenses; [ unlicense cc-by-nc-sa-30 ];
```

See the footer of zh.minecraft.wiki
