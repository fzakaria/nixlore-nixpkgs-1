From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matrix-zulip-bridge: init at 0.4.1
Date: Sun, 15 Sep 2024 14:53:50 +0000
Message-ID: <337953.rc1760063979@nixpkgs.nixlore.dev>
In-Reply-To: <337953.patch.c897256c1035@nixpkgs.nixlore.dev>
References: <337953@nixpkgs.nixlore.dev> <337953.patch.c897256c1035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337953#discussion_r1760063979
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/matrix-zulip-bridge/package.nix b/pkgs/by-name/ma/matrix-zulip-bridge/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +      coloredlogs
> +      emoji
> +      markdownify
> +      mautrix
> +      python-dotenv
> +      ruamel-yaml
> +    ]
> +    ++ [ zulip-emoji-mapping ];

```suggestion
      zulip-emoji-mapping
    ];
```
