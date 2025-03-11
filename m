From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] electron-{bin,source,chromedriver}_35: init at 35.0.3
Date: Tue, 11 Mar 2025 19:36:18 +0000
Message-ID: <387294.c2715501078@nixpkgs.nixlore.dev>
In-Reply-To: <387294@nixpkgs.nixlore.dev>
References: <387294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387294#issuecomment-2715501078
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could this be all that needs to change?
> 
> ```
> diff --git i/pkgs/development/tools/electron/info.json w/pkgs/development/tools/electron/info.json
> index 6847c0d38e98..4b03df4101f8 100644
> --- i/pkgs/development/tools/electron/info.json
> +++ w/pkgs/development/tools/electron/info.json
> @@ -1937,7 +1937,7 @@
>              }
>          },
>          "electron_yarn_hash": "0l38rbmlrcrgkw7ggj33xszcs7arm601gzq4c8v0rn3m5zp6yr77",
> -        "modules": "133",
> +        "modules": 133,
>          "node": "22.14.0",
>          "version": "35.0.1"
>      }
> ```

Perhaps.
I didn't know what exactly was inside `info.json` so I didn't occur to me that it might be the culprit.

If the subtask works, hopefully the entire build works too.
