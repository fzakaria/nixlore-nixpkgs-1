From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kikoplay: init at 1.0.3
Date: Fri, 22 Nov 2024 08:06:49 +0000
Message-ID: <354929.rc1853441978@nixpkgs.nixlore.dev>
In-Reply-To: <354929.patch.0cd0e98df198@nixpkgs.nixlore.dev>
References: <354929@nixpkgs.nixlore.dev> <354929.patch.0cd0e98df198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354929#discussion_r1853441978
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ki/kikoplay/package.nix b/pkgs/by-name/ki/kikoplay/package.nix
> @@ -0,0 +1,90 @@
> [...]
> +      --set QT_QPA_PLATFORM xcb \
> +      --set XDG_SESSION_TYPE x11
> +  '';
> +
> +  meta = {
> +    mainProgram = "KikoPlay";
> +    maintainers = with lib.maintainers; [ xddxdd ];
> +    description = "KikoPlay - NOT ONLY A Full-Featured Danmu Player";

```suggestion
    description = "More than a Full-Featured Danmu Player";
```
