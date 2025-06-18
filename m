From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] devmode: refactor, modernize
Date: Wed, 18 Jun 2025 10:57:54 +0000
Message-ID: <409766.rc2154306465@nixpkgs.nixlore.dev>
In-Reply-To: <409766.patch.14986e657344@nixpkgs.nixlore.dev>
References: <409766@nixpkgs.nixlore.dev> <409766.patch.14986e657344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409766#discussion_r2154306465
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/devmode/package.nix b/pkgs/by-name/de/devmode/package.nix
> @@ -1,123 +1,111 @@
> [...]
> +      watchexec
> +      build-and-link
> +    ];
> +    text = ''
> +      watchexec \
> +        --shell=none \
> +        --restart \
> +        --print-events \

```suggestion
```

This is slightly noisy, I recommend removing that.
