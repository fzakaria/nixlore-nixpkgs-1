From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] diagon: init at 1.1.158
Date: Fri, 13 Sep 2024 19:59:36 +0000
Message-ID: <297736.rc1759424776@nixpkgs.nixlore.dev>
In-Reply-To: <297736.patch.f13454b488eb@nixpkgs.nixlore.dev>
References: <297736@nixpkgs.nixlore.dev> <297736.patch.f13454b488eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297736#discussion_r1759424776
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/diagon/package.nix b/pkgs/by-name/di/diagon/package.nix
> @@ -0,0 +1,72 @@
> [...]
> +    "-DFETCHCONTENT_FULLY_DISCONNECTED=true"
> +  ];
> +
> +  meta = src.meta // {
> +    description = "An interactive interpreter that transforms markdown-style expression into an ascii-art representation";
> +    license = lib.licenses.mit;
> +    maintainers = [ lib.maintainers.petertrotman ];
> +    mainProgram = "diagon";

```suggestion
    mainProgram = "diagon";
    platforms = lib.platforms.unix;
```
