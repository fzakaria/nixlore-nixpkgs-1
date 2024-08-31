From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matrix-zulip-bridge: init at 0.4.1
Date: Sat, 31 Aug 2024 19:39:38 +0000
Message-ID: <337953.rc1739910594@nixpkgs.nixlore.dev>
In-Reply-To: <337953@nixpkgs.nixlore.dev>
References: <337953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337953#discussion_r1739910594
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/matrixzulipbridge/default.nix b/pkgs/development/python-modules/matrixzulipbridge/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +    emoji
> +    markdownify
> +    mautrix
> +    python-dotenv
> +    ruamel-yaml
> +    zulip-emoji-mapping
> +  ];
> +

```suggestion

pythonRelaxDeps = [
  "bidict"
  "markdownify"
  "ruamel-yaml"
];
```

This is less fragile than applying substitutions.
