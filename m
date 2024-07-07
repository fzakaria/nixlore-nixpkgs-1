From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tinymist: 0.11.13 -> 0.11.14
Date: Sun, 07 Jul 2024 16:20:24 +0000
Message-ID: <325275.rc1667724577@nixpkgs.nixlore.dev>
In-Reply-To: <325275.rc1667724449@nixpkgs.nixlore.dev>
References: <325275@nixpkgs.nixlore.dev> <325275.rc1667724449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325275#discussion_r1667724577
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
> @@ -3040,7 +3040,9 @@ let
>          };
>        };
>  
> -      mgt19937.typst-preview = callPackage ./mgt19937.typst-preview { };
> +      mgt19937.typst-preview = throw ''

Apparently yes.
