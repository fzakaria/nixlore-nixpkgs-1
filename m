From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] color-scheme-generator: init at 0.9.2.1
Date: Sun, 22 Dec 2024 16:59:39 +0000
Message-ID: <367239.rc1894995320@nixpkgs.nixlore.dev>
In-Reply-To: <367239.patch.d0df3b9fedea@nixpkgs.nixlore.dev>
References: <367239@nixpkgs.nixlore.dev> <367239.patch.d0df3b9fedea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367239#discussion_r1894995320
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/color-scheme-generator/package.nix b/pkgs/by-name/co/color-scheme-generator/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +    openssl
> +    sqlite
> +  ];
> +
> +  env = {
> +    OPENSSL_NO_VENDOR = 1;
> +  };
> +

`passthru.updateScript = gitUpdater { rev-prefix = "v"; };`

Update script so the bot sends the updates as pull requests, and, because you are the maintainer, you can merge those PRs tagging another bot.
