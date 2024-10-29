From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tygo: init at 0.2.17
Date: Tue, 29 Oct 2024 06:41:40 +0000
Message-ID: <351800.rc1820170845@nixpkgs.nixlore.dev>
In-Reply-To: <351800.patch.4dbe44a147dd@nixpkgs.nixlore.dev>
References: <351800@nixpkgs.nixlore.dev> <351800.patch.4dbe44a147dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351800#discussion_r1820170845
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ty/tygo/package.nix b/pkgs/by-name/ty/tygo/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +    "-extldflags -static"
> +  ];
> +
> +  meta = with lib; {
> +    description = "Generate Typescript types from Golang source code";
> +    homepage = "https://github.com/gzuidhof/tygo";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ alexymantha ];

```suggestion
  meta = {
    description = "Generate Typescript types from Golang source code";
    homepage = "https://github.com/gzuidhof/tygo";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ alexymantha ];
```

Also missing `mainProgram`
