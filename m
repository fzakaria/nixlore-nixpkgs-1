From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions.sdras.night-owl: init 2.0.1
Date: Fri, 21 Jun 2024 23:28:36 +0000
Message-ID: <320649.rc1649495477@nixpkgs.nixlore.dev>
In-Reply-To: <320649.patch.d78c0a37dfd7@nixpkgs.nixlore.dev>
References: <320649@nixpkgs.nixlore.dev> <320649.patch.d78c0a37dfd7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320649#discussion_r1649495477
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
> @@ -3962,6 +3962,31 @@ let
>          };
>        };
>  
> +      sdras.night-owl = buildVscodeMarketplaceExtension {

```suggestion
      sdras.night-owl = buildVscodeMarketplaceExtension rec {
```
