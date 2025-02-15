From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tparted: init at 2025-01-24
Date: Sat, 15 Feb 2025 13:39:05 +0000
Message-ID: <379607.rc1957119454@nixpkgs.nixlore.dev>
In-Reply-To: <379607.patch.26bd2949967e@nixpkgs.nixlore.dev>
References: <379607@nixpkgs.nixlore.dev> <379607.patch.26bd2949967e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379607#discussion_r1957119454
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tp/tparted/package.nix b/pkgs/by-name/tp/tparted/package.nix
> @@ -0,0 +1,93 @@
> [...]
> +
> +  meta = {
> +    description = "Text-based user interface (TUI) frontend for parted";
> +    homepage = "https://github.com/Kagamma/tparted";
> +    changelog = "https://github.com/Kagamma/tparted/releases/tag/${finalAttrs.version}";
> +    license = lib.licenses.gpl3;
> +    maintainers = with lib.maintainers; [ liberodark ];
> +    sourceProvenance = [ lib.sourceTypes.binaryBytecode ];

```suggestion
    sourceProvenance = [ lib.sourceTypes.binaryNativecode ];
```
I guess this is more accurate?
https://nixos.org/manual/nixpkgs/unstable/#sec-meta-sourceProvenance
