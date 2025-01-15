From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] readest: init at 0.9.7
Date: Wed, 15 Jan 2025 22:51:28 +0000
Message-ID: <372249.rc1917439542@nixpkgs.nixlore.dev>
In-Reply-To: <372249.patch.d7e055443e78@nixpkgs.nixlore.dev>
References: <372249@nixpkgs.nixlore.dev> <372249.patch.d7e055443e78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372249#discussion_r1917439542
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/readest/package.nix b/pkgs/by-name/re/readest/package.nix
> @@ -0,0 +1,100 @@
> [...]
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Modern, feature-rich ebook reader";
> +    homepage = "https://github.com/readest/readest";
> +    mainProgram = "readest";
> +    license = with lib.licenses; [ agpl3Plus ];

Nit: it doesn't need to be an array
```suggestion
    license = lib.licenses.agpl3Plus;
```
