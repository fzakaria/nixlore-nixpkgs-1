From: "liff" <liff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Package] Added DITA-OT Package
Date: Thu, 21 Mar 2024 07:33:38 +0000
Message-ID: <295432.rc1533360263@nixpkgs.nixlore.dev>
In-Reply-To: <295432.r1950947910@nixpkgs.nixlore.dev>
References: <295432@nixpkgs.nixlore.dev> <295432.r1950947910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295432#discussion_r1533360263
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/dita-ot/package.nix b/pkgs/by-name/di/dita-ot/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +    homepage = "https://dita-ot.org";
> +    changelog = "https://www.dita-ot.org/dev/release-notes/#v${finalAttrs.version}";
> +    description = "The open-source publishing engine for content authored in the Darwin Information Typing Architecture";
> +    license = lib.licenses.asl20;
> +    mainProgram = "dita";
> +    platforms = lib.platforms.all;
> +    sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
> +    maintainers = with lib.maintainers; [ rrcomtech ];

```
       error: undefined variable 'rrcomtech'
```

I think you mean:

```suggestion
    maintainers = with lib.maintainers; [ robertr ];
```
