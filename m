From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] navidrome: introduce plugin infrastructure
Date: Sat, 18 Oct 2025 22:39:30 +0000
Message-ID: <424464.rc2442648804@nixpkgs.nixlore.dev>
In-Reply-To: <424464.rc2442602713@nixpkgs.nixlore.dev>
References: <424464@nixpkgs.nixlore.dev> <424464.rc2442602713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424464#discussion_r2442648804
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/navidrome.nix b/nixos/modules/services/audio/navidrome.nix
> @@ -27,7 +27,16 @@ in
> [...]
> +        example = literalExpression ''
> +          pkgs.navidrome.override {
> +            plugins = with pkgs.navidromePlugins; [
> +              wikimedia
> +              coverartarchive
> +            ];
> +          }
> +        ''

thanks was on another branch and just yolo-committing, hoping to give this deeper attention soon.
