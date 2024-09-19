From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rime-ice: init at 2024.05.21
Date: Thu, 19 Sep 2024 10:33:43 +0000
Message-ID: <342933.rc1766593974@nixpkgs.nixlore.dev>
In-Reply-To: <342933.patch.92caa3d1a806@nixpkgs.nixlore.dev>
References: <342933@nixpkgs.nixlore.dev> <342933.patch.92caa3d1a806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342933#discussion_r1766593974
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/rime-ice/package.nix b/pkgs/by-name/ri/rime-ice/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +    mkdir -p $out/share/rime-data
> +    cp -r ./* $out/share/rime-data
> +  '';
> +
> +  meta = {
> +    description = "Rime 配置：雾凇拼音 | 长期维护的简体词库";
> +    homepage = "https://github.com/iDvel/rime-ice";
> +    license = lib.licenses.gpl3;

```suggestion
    license = lib.licenses.gpl3Only;
```
