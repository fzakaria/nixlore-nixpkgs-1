From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mars: cleanup
Date: Thu, 13 Mar 2025 09:20:14 +0000
Message-ID: <389383.rc1993095972@nixpkgs.nixlore.dev>
In-Reply-To: <389383.patch.fc12525b0c9e@nixpkgs.nixlore.dev>
References: <389383@nixpkgs.nixlore.dev> <389383.patch.fc12525b0c9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389383#discussion_r1993095972
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mars/package.nix b/pkgs/by-name/ma/mars/package.nix
> @@ -3,31 +3,36 @@
> [...]
> +    libGLU
>      sfml
> -    fribidi
>      taglib
>    ];
> +
>    installPhase = ''
> +    runHook prePatch

```suggestion
    runHook preInstall
```
