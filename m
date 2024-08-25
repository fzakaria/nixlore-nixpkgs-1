From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-cursor: init at 0.40.4
Date: Sun, 25 Aug 2024 23:24:16 +0000
Message-ID: <337331.rc1730452215@nixpkgs.nixlore.dev>
In-Reply-To: <337331.r2259397771@nixpkgs.nixlore.dev>
References: <337331@nixpkgs.nixlore.dev> <337331.r2259397771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337331#discussion_r1730452215
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cursor/package.nix b/pkgs/by-name/cu/cursor/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/
> +    cp -r bin $out/bin
> +
> +    mkdir -p $out/share/${pname}

```suggestion
    mkdir -p $out/share/cursor
```
#277994
