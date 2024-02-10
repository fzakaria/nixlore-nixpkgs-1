From: "jtbx" <jtbx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rose-pine-cursor: init at 1.1.0
Date: Sat, 10 Feb 2024 02:15:23 +0000
Message-ID: <287612.rc1484932812@nixpkgs.nixlore.dev>
In-Reply-To: <287612.patch.d444ffff4912@nixpkgs.nixlore.dev>
References: <287612@nixpkgs.nixlore.dev> <287612.patch.d444ffff4912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287612#discussion_r1484932812
X-GitHub-Login: jtbx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/rose-pine-cursor/package.nix b/pkgs/by-name/ro/rose-pine-cursor/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  meta = {
> +    description = "Soho vibes for Cursors";
> +    downloadPage = "https://github.com/rose-pine/cursor";
> +    homepage = "https://rosepinetheme.com/";
> +    license = lib.licenses.gpl3;
> +    maintainers = with lib.maintainers; [ aikooo7 ];
> +  };

```suggestion
  meta = with lib; {
    description = "Soho vibes for Cursors";
    downloadPage = "https://github.com/rose-pine/cursor/releases";
    homepage = "https://rosepinetheme.com/";
    license = licenses.gpl3;
    maintainers = with maintainers; [ aikooo7 ];
  };
```
