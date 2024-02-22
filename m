From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.earthly.earthfile-syntax-highlighting: init at 0.0.16
Date: Thu, 22 Feb 2024 19:22:56 +0000
Message-ID: <289148.rc1499800142@nixpkgs.nixlore.dev>
In-Reply-To: <289148.patch.4bf9291caa8b@nixpkgs.nixlore.dev>
References: <289148@nixpkgs.nixlore.dev> <289148.patch.4bf9291caa8b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289148#discussion_r1499800142
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
> @@ -1303,6 +1303,23 @@ let
> [...]
>        };
>  
> +      earthly.earthfile-syntax-highlighting = buildVscodeMarketplaceExtension {
> +        mktplcRef = {
> +          name = "earthfile-syntax-highlighting";
> +          publisher = "earthly";
> +          version = "0.0.16";
> +          sha256 = "c54d6fd4d2f503a1031be92ff118b5eb1b997907511734e730e08b1a90a6960f";

```suggestion
          hash = "sha256-xU1v1NL1A6EDG+kv8Ri16xuZeQdRFzTnMOCLGpCmlg8=";
```
this should be an SRI hash
