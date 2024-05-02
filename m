From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kotlin-interactive-shell: init at 0.5.2
Date: Thu, 02 May 2024 09:17:50 +0000
Message-ID: <285902.rc1587322794@nixpkgs.nixlore.dev>
In-Reply-To: <285902.r2035239639@nixpkgs.nixlore.dev>
References: <285902@nixpkgs.nixlore.dev> <285902.r2035239639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285902#discussion_r1587322794
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ki/ki/package.nix b/pkgs/by-name/ki/ki/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +      - Type inference command
> +      - Downloading dependencies in runtime using Maven coordinates
> +      - List declared symbols
> +    '';
> +    homepage = "https://github.com/Kotlin/kotlin-interactive-shell";
> +    license = licenses.asl20;
> +    maintainers = [ maintainers.starsep ];
> +    platforms = platforms.all;

```suggestion
    platforms = jre.meta.platforms;
```
