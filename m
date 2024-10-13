From: "Balssh" <Balssh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.blink-cmp: init at 0.3.1
Date: Sun, 13 Oct 2024 15:04:51 +0000
Message-ID: <348105.rc1798395054@nixpkgs.nixlore.dev>
In-Reply-To: <348105.rc1798298490@nixpkgs.nixlore.dev>
References: <348105@nixpkgs.nixlore.dev> <348105.rc1798298490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348105#discussion_r1798395054
X-GitHub-Login: Balssh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -199,6 +199,51 @@ in
> [...]
> +        rev = "deba523406f45eb0a227c33d57a8d75a79abb4cf";
> +        hash = "sha256-0lsyk03bjz4564j9k10vkwcc301vlz8xib86hfc527lbhba2jham";
> +      };
> +      blink-fuzzy-lib = rustPlatform.buildRustPackage {
> +        pname = "blink-fuzzy-lib";
> +        inherit version src;
> +
> +        sourceRoot = "./.";

Thanks for the detailed comments! Will look into fixing the PR as soon as possible.
