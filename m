From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncc: init at 0.38.3
Date: Mon, 05 May 2025 00:44:58 +0000
Message-ID: <402099.rc2072758657@nixpkgs.nixlore.dev>
In-Reply-To: <402099.patch.2f9dd99926e5@nixpkgs.nixlore.dev>
References: <402099@nixpkgs.nixlore.dev> <402099.patch.2f9dd99926e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402099#discussion_r2072758657
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nc/ncc/package.nix b/pkgs/by-name/nc/ncc/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +    yarnInstallHook
> +    nodejs
> +  ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    homepage = "https://www.npmjs.com/package/@vercel/ncc";

```suggestion
    homepage = "https://www.npmjs.com/package/@vercel/ncc";
    downloadPage = "https://github.com/vercel/ncc";
```
