From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wechat-uos: init at 1.0.0.238
Date: Wed, 13 Mar 2024 13:47:55 +0000
Message-ID: <293730.rc1523295638@nixpkgs.nixlore.dev>
In-Reply-To: <293730.patch.62232e8d7eab@nixpkgs.nixlore.dev>
References: <293730@nixpkgs.nixlore.dev> <293730.patch.62232e8d7eab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293730#discussion_r1523295638
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/wechat-uos/package.nix b/pkgs/by-name/we/wechat-uos/package.nix
> @@ -0,0 +1,221 @@
> [...]
> +        runHook postInstall
> +      '';
> +
> +      meta = with lib; {
> +        description = "Messaging app";
> +        homepage = "https://weixin.qq.com/";
> +        license = licenses.unfree;
> +        platforms = with platforms; [ "x86_64-linux" "aarch64-linux" ];

```suggestion
        platforms = [ "x86_64-linux" "aarch64-linux" ];
```
Nitpick, suggested by [nil](https://github.com/oxalica/nil).
