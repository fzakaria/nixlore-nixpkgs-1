From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] melodeon: init at 0.4.1
Date: Mon, 02 Sep 2024 13:51:44 +0000
Message-ID: <337782.rc1740957448@nixpkgs.nixlore.dev>
In-Reply-To: <337782.r2275717243@nixpkgs.nixlore.dev>
References: <337782@nixpkgs.nixlore.dev> <337782.r2275717243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337782#discussion_r1740957448
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/melodeon/default.nix b/pkgs/applications/audio/melodeon/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    wrapQtAppsHook
> +  ];
> +
> +  cmakeFlags = [ "-DCMAKE_BUILD_TYPE=Release" ];
> +
> +  meta = with lib; {
> +    description = "QWebEngine wrapper for MaterialSkin on Lyrion Music Server (formerly Logitech Media Server)";
> +    mainprogram = "melodeon";

```suggestion
    mainProgram = "melodeon";
```

fix ci.
