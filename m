From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/fish: allow disabling completion generation
Date: Fri, 20 Jun 2025 08:09:21 +0000
Message-ID: <418328.rc2158307046@nixpkgs.nixlore.dev>
In-Reply-To: <418328.rc2158282450@nixpkgs.nixlore.dev>
References: <418328@nixpkgs.nixlore.dev> <418328.rc2158282450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418328#discussion_r2158307046
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/fish.nix b/nixos/modules/programs/fish.nix
> @@ -72,6 +72,11 @@ in
>          '';
>        };
>  
> +      generateCompletions = lib.mkEnableOption "generating completion files from man pages" // {

Looks like `vendor` is for `/share/fish/vendor_*` so this doesn't really fit.
