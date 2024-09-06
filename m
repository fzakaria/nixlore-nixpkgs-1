From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lxgw-wenkai-screen: init at version 1.330
Date: Fri, 06 Sep 2024 19:58:53 +0000
Message-ID: <309468.rc1747651338@nixpkgs.nixlore.dev>
In-Reply-To: <309468.patch.d66577ee069b@nixpkgs.nixlore.dev>
References: <309468@nixpkgs.nixlore.dev> <309468.patch.d66577ee069b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309468#discussion_r1747651338
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lx/lxgw-wenkai-screen/package.nix b/pkgs/by-name/lx/lxgw-wenkai-screen/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "LXGW WenKai for Screen Reading.";
> +    homepage = "https://github.com/lxgw/LxgwWenKai-Screen";
> +    license = licenses.ofl;
> +    platforms = platforms.all;
> +    maintainers = with maintainers; [ lebensterben ];
> +  };

```suggestion
  meta = {
    description = "LXGW WenKai font optimized for screen reading";
    homepage = "https://github.com/lxgw/LxgwWenKai-Screen";
    license = lib.licenses.ofl;
    platforms = lib.platforms.all;
    maintainers = with lib.maintainers; [ lebensterben ];
  };
```
