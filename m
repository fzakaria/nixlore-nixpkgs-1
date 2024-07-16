From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.sswg.swift-lang: init at 1.10.4
Date: Tue, 16 Jul 2024 19:04:40 +0000
Message-ID: <326702.rc1679935791@nixpkgs.nixlore.dev>
In-Reply-To: <326702.patch.d0a10df9d07b@nixpkgs.nixlore.dev>
References: <326702@nixpkgs.nixlore.dev> <326702.patch.d0a10df9d07b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326702#discussion_r1679935791
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
> @@ -4266,6 +4266,23 @@ let
> [...]
>        };
>  
> +      sswg.swift-lang = buildVscodeMarketplaceExtension {
> +        mktplcRef = {
> +          name = "swift-lang";
> +          publisher = "sswg";
> +          version = "1.10.4";
> +          sha256 = "sha256-5NrWBuaNdDNF0ON0HUwdwPFsRO3Hfe0UW4AooJbjiA0=";

```suggestion
          hash = "sha256-5NrWBuaNdDNF0ON0HUwdwPFsRO3Hfe0UW4AooJbjiA0=";
```
