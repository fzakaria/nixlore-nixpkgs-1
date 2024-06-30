From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fcitx5-pinyin-{minecraft,moegirl,zhwiki}: init
Date: Sun, 30 Jun 2024 15:19:17 +0000
Message-ID: <321149.rc1660201000@nixpkgs.nixlore.dev>
In-Reply-To: <321149.patch.74bc5097dd56@nixpkgs.nixlore.dev>
References: <321149@nixpkgs.nixlore.dev> <321149.patch.74bc5097dd56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321149#discussion_r1660201000
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fc/fcitx5-pinyin-moegirl/package.nix b/pkgs/by-name/fc/fcitx5-pinyin-moegirl/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +  '';
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Fcitx 5 pinyin dictionary from zh.moegirl.org.cn";
> +    homepage = "https://github.com/outloudvi/mw2fcitx";
> +    license = lib.licenses.unlicense;

```suggestion
    license = with lib.licenses; [ unlicense cc-by-nc-sa-30 ];
```

Also see footer
