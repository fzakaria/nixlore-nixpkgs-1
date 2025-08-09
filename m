From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gh-user-stars: init at 0-unstable-2021-11-15
Date: Sat, 09 Aug 2025 13:51:56 +0000
Message-ID: <413191.rc2264722005@nixpkgs.nixlore.dev>
In-Reply-To: <413191.rc2264682114@nixpkgs.nixlore.dev>
References: <413191@nixpkgs.nixlore.dev> <413191.rc2264682114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413191#discussion_r2264722005
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/gh-user-stars/package.nix b/pkgs/by-name/gh/gh-user-stars/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +    gh
> +    jq
> +  ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    install -Dm644 $src/libs.sh $out/share/libs.sh

@SuperSandro2000 Is there a reason for it to be in a subdir in `$out/share`?  I can't seem to find relevant documentation for that.
