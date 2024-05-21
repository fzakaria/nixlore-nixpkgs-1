From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sonarlint-ls: init at 3.5.1.75119
Date: Tue, 21 May 2024 07:48:34 +0000
Message-ID: <313158.rc1607808296@nixpkgs.nixlore.dev>
In-Reply-To: <313158.patch.07f5f277e1eb@nixpkgs.nixlore.dev>
References: <313158@nixpkgs.nixlore.dev> <313158.patch.07f5f277e1eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313158#discussion_r1607808296
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/sonarlint-ls/package.nix b/pkgs/by-name/so/sonarlint-ls/package.nix
> @@ -0,0 +1,113 @@
> [...]
> +    !ConnectedModeMediumTests,
> +    !JavaMediumTests"
> +  ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/bin $out/share $out/share/plugins

```suggestion
    mkdir -p $out/{bin,share/plugins}
```
