From: "whiteley" <whiteley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] simde: init at 0.7.6
Date: Wed, 01 Nov 2023 03:43:00 +0000
Message-ID: <264701.rc1378362763@nixpkgs.nixlore.dev>
In-Reply-To: <264701.rc1378306055@nixpkgs.nixlore.dev>
References: <264701@nixpkgs.nixlore.dev> <264701.rc1378306055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264701#discussion_r1378362763
X-GitHub-Login: whiteley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/simde/package.nix b/pkgs/by-name/si/simde/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +    mkdir -p $out/include
> +    cp -a ${pname} $out/include
> +
> +    install -Dt $out/share/doc/${pname} README.md
> +
> +    runHook postInstall
> +  '';

Honestly, I'm not that familar with meson and I didn't see a `Makefile` or similar and combined with the fedora spec file manually copying the files I assumed that was the most straightforward path. Thanks for the suggestion it bundled up nicely.
