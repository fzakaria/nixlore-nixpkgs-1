From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gale: init at 0.4.0
Date: Wed, 22 May 2024 12:16:27 +0000
Message-ID: <313653.rc1609844604@nixpkgs.nixlore.dev>
In-Reply-To: <313653.patch.aea7d962d24e@nixpkgs.nixlore.dev>
References: <313653@nixpkgs.nixlore.dev> <313653.patch.aea7d962d24e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313653#discussion_r1609844604
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/gale/default.nix b/pkgs/games/gale/default.nix
> @@ -0,0 +1,82 @@
> [...]
> +  meta = with lib; {
> +    description = "A client for installing mods for popular Steam games";
> +    homepage = "https://github.com/Kesomannen/gale";
> +    license = licenses.gpl3;
> +    maintainers = with maintainers; [ TestAccount666 ];
> +    mainProgram = "gale";
> +  };
> +}

```suggestion
})
```
