From: "Erethon" <Erethon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.strip-tags: Init at 0.5.1
Date: Sun, 02 Feb 2025 21:45:04 +0000
Message-ID: <375957.rc1938587377@nixpkgs.nixlore.dev>
In-Reply-To: <375957.rc1938585742@nixpkgs.nixlore.dev>
References: <375957@nixpkgs.nixlore.dev> <375957.rc1938585742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375957#discussion_r1938587377
X-GitHub-Login: Erethon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/strip-tags/package.nix b/pkgs/by-name/st/strip-tags/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +    click
> +    html5lib
> +  ];
> +
> +  nativeCheckInputs = with python3Packages; [
> +    pytestCheckHook
> +    pyyaml
> +  ];

I should have figured out that `versionCheckHook` wouldn't work automagically without some setting up first. Have confirmed that I see
```
Successfully managed to find version 0.5.1 in the output of the command /nix/store/j1553bf5g4nz1k7cwpcpil3ck35v4631-strip-tags-0.5.1/bin/strip-tags --version
strip-tags, version 0.5.1
```
in the output now. Thank you for the guidance!
