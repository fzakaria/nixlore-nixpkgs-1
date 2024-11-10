From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rime-zhwiki: init at 20240909
Date: Sun, 10 Nov 2024 09:49:17 +0000
Message-ID: <354931.rc1835642763@nixpkgs.nixlore.dev>
In-Reply-To: <354931.patch.fd214590b6ac@nixpkgs.nixlore.dev>
References: <354931@nixpkgs.nixlore.dev> <354931.patch.fd214590b6ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354931#discussion_r1835642763
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/rime-zhwiki/package.nix b/pkgs/by-name/ri/rime-zhwiki/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    maintainers = with lib.maintainers; [ xddxdd ];
> +    description = "RIME dictionary file for entries from zh.wikipedia.org";
> +    homepage = "https://github.com/felixonmars/fcitx5-pinyin-zhwiki";
> +    license = lib.licenses.unlicense;

Wrong license.

https://github.com/felixonmars/fcitx5-pinyin-zhwiki/blob/8d1a0262b894ca194014308f406c19d0153b5b13/README#L44

https://archlinux.org/packages/extra/any/rime-pinyin-zhwiki/
