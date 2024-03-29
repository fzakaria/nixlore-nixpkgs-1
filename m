From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] railway-travel: init at 2.4.0
Date: Fri, 29 Mar 2024 16:08:39 +0000
Message-ID: <299999.rc1544654500@nixpkgs.nixlore.dev>
In-Reply-To: <299999.patch.a233581eaadd@nixpkgs.nixlore.dev>
References: <299999@nixpkgs.nixlore.dev> <299999.patch.a233581eaadd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299999#discussion_r1544654500
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/railway-travel/package.nix b/pkgs/by-name/ra/railway-travel/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +    ];
> +
> +  meta = with lib; {
> +    description = "Find all your travel information";
> +    homepage = "https://gitlab.com/schmiddi-on-mobile/railway";
> +    changelog = "https://gitlab.com/schmiddi-on-mobile/railway/-/blob/${src.rev}/CHANGELOG.md";
> +    license = licenses.gpl3Plus;
> +    maintainers = with maintainers; [lilacious];

```suggestion
    maintainers = with maintainers; [ lilacious ];
```

See https://github.com/NixOS/rfcs/blob/master/rfcs/0166-nix-formatting.md#attribute-sets-and-lists. Are you using Alejandra?
