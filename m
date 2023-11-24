From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] khard: 0.18.0 -> 0.19.0
Date: Fri, 24 Nov 2023 14:48:40 +0000
Message-ID: <269609.rc1404432377@nixpkgs.nixlore.dev>
In-Reply-To: <269609.patch.50cf210aeba6@nixpkgs.nixlore.dev>
References: <269609@nixpkgs.nixlore.dev> <269609.patch.50cf210aeba6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269609#discussion_r1404432377
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/khard/default.nix b/pkgs/applications/misc/khard/default.nix
> @@ -28,7 +31,8 @@ python3.pkgs.buildPythonApplication rec {
>    ];
>  
>    postInstall = ''
> -    install -D misc/zsh/_khard $out/share/zsh/site-functions/_khard
> +    # install -D misc/zsh/_khard $out/share/zsh/site-functions/_khard

Why was this commented?
If it is not necessary anymore, remove the line.
