From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.tt-flash: init at 3.3.3
Date: Thu, 14 Aug 2025 08:28:12 +0000
Message-ID: <421689.rc2275889953@nixpkgs.nixlore.dev>
In-Reply-To: <421689.patch.b44db68d42d5@nixpkgs.nixlore.dev>
References: <421689@nixpkgs.nixlore.dev> <421689.patch.b44db68d42d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421689#discussion_r2275889953
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tt-tools-common/default.nix b/pkgs/development/python-modules/tt-tools-common/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +    textual
> +    requests
> +    tqdm
> +    pydantic
> +  ];
> +
> +  meta = {
> +    description = "This is a space for common utilities shared across Tentorrent tools. This is a helper library and not a standalone tool.";

```suggestion
    description = "Helper library for common utilities shared across Tentorrent tools";
```
