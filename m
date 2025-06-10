From: "tuxy" <tuxy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xenia-canary: init at 0-unstable-2025-06-07
Date: Tue, 10 Jun 2025 23:57:24 +0000
Message-ID: <415209.rc2138938913@nixpkgs.nixlore.dev>
In-Reply-To: <415209.rc2138294722@nixpkgs.nixlore.dev>
References: <415209@nixpkgs.nixlore.dev> <415209.rc2138294722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415209#discussion_r2138938913
X-GitHub-Login: tuxy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xe/xenia-canary/package.nix b/pkgs/by-name/xe/xenia-canary/package.nix
> @@ -0,0 +1,102 @@
> [...]
> +      keywords = [ "xbox" ];
> +    })
> +  ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p $out/bin
> +    cp -a ./build/bin/*/*/* $out/bin/

Yeah, seems to work fine with a test game. I just pushed another commit. Hope everything goes well.
