From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] jujutsu: refactor, add emily to maintainers
Date: Thu, 05 Sep 2024 07:10:57 +0000
Message-ID: <339702.rc1744924089@nixpkgs.nixlore.dev>
In-Reply-To: <339702.rc1744887784@nixpkgs.nixlore.dev>
References: <339702@nixpkgs.nixlore.dev> <339702.rc1744887784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339702#discussion_r1744924089
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ju/jujutsu/package.nix b/pkgs/by-name/ju/jujutsu/package.nix
> @@ -0,0 +1,124 @@
> [...]
> +
> +  buildInputs =
> +    [
> +      zstd
> +      libgit2
> +      libssh2
> +    ]
> +    ++ lib.optional (!stdenv.hostPlatform.isDarwin) [ openssl ]

Thanks, typo 🫠 Fixed!

We need to lint for this…
