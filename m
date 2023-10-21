From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Patch flutter 3.13.4
Date: Sat, 21 Oct 2023 09:50:59 +0000
Message-ID: <262188.rc1367698925@nixpkgs.nixlore.dev>
In-Reply-To: <262188.patch.68b79079220d@nixpkgs.nixlore.dev>
References: <262188@nixpkgs.nixlore.dev> <262188.patch.68b79079220d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262188#discussion_r1367698925
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/flutter/flutter.nix b/pkgs/development/compilers/flutter/flutter.nix
> @@ -83,6 +83,11 @@ let
>          cp -r . $out
>          ln -sf ${dart} $out/bin/cache/dart-sdk
>  
> +        # Dart VSCode plugin specifically look for the following file in:

```suggestion
        # Dart VS Code plugin specifically look for the following file in: 
```

https://code.visualstudio.com/brand#brand-name
