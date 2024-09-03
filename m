From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beon: init at 2024-02-26
Date: Tue, 03 Sep 2024 04:07:44 +0000
Message-ID: <337890.rc1741399955@nixpkgs.nixlore.dev>
In-Reply-To: <337890.patch.f7a50a06ddf5@nixpkgs.nixlore.dev>
References: <337890@nixpkgs.nixlore.dev> <337890.patch.f7a50a06ddf5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337890#discussion_r1741399955
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/beon/package.nix b/pkgs/by-name/be/beon/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    description = "Neon stencil typeface";
> +    homepage = "https://noirblancrouge.com/fonts/beon-display";
> +    license = [ licenses.ofl ];
> +    maintainers = [ maintainers.raboof ];

```suggestion
    maintainers = with lib.maintainers; [ raboof ];
```
