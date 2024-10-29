From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] s7: init at 11.2-unstable-2024-11-02
Date: Tue, 29 Oct 2024 11:09:46 +0000
Message-ID: <326772.rc1820594440@nixpkgs.nixlore.dev>
In-Reply-To: <326772.rc1819648921@nixpkgs.nixlore.dev>
References: <326772@nixpkgs.nixlore.dev> <326772.rc1819648921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326772#discussion_r1820594440
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/s7/s7/package.nix b/pkgs/by-name/s7/s7/package.nix
> @@ -0,0 +1,74 @@
> [...]
> +        -lm \
> +        -ldl \
> +        -DWITH_MAIN \
> +        -DWITH_NOTCURSES \
> +        -lnotcurses-core
> +
> +    runHook postBuild
> +  '';

> what is this actually building, if the point is just to include it as source

You can build s7 as a standalone REPL, which is probably useful at least as an evaluation tool to check the language feature support quickly (and eventually someone will like this specific Scheme implementation best as a standalone REPL too)
