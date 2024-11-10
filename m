From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tinyfetch: init at 0.2
Date: Sun, 10 Nov 2024 12:19:32 +0000
Message-ID: <354927.rc1835678727@nixpkgs.nixlore.dev>
In-Reply-To: <354927.patch.cbab3526ee38@nixpkgs.nixlore.dev>
References: <354927@nixpkgs.nixlore.dev> <354927.patch.cbab3526ee38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354927#discussion_r1835678727
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tinyfetch/package.nix b/pkgs/by-name/ti/tinyfetch/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +  '';
> +
> +  meta = {
> +    description = "A simple fetch in C which is tiny and fast";
> +    homepage = "https://github.com/abrik1/tinyfetch";
> +    license = lib.licenses.mit;
> +    mainProgram = "tinyfetch";
> +    maintainers = with lib.maintainers; [ pagedMov ];

```suggestion
    maintainers = with lib.maintainers; [ pagedMov ];
    platforms = lib.platforms.unix;
```

Since it depends on some environment variables commonly found on unix systems
