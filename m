From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] newelle: init at 0.9.7
Date: Thu, 22 May 2025 05:15:49 +0000
Message-ID: <409626.rc2101646697@nixpkgs.nixlore.dev>
In-Reply-To: <409626.patch.364a4d0d44b6@nixpkgs.nixlore.dev>
References: <409626@nixpkgs.nixlore.dev> <409626.patch.364a4d0d44b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409626#discussion_r2101646697
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/newelle/package.nix b/pkgs/by-name/ne/newelle/package.nix
> @@ -0,0 +1,101 @@
> [...]
> +    }"
> +  ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    homepage = "https://github.com/qwersyk/Newelle";
> +    description = "Ultimate Virtual Assistant ";

```suggestion
    description = "Ultimate Virtual Assistant";
```
