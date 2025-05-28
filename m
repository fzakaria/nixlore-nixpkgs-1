From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] headscale: 0.25.1 -> 0.26.0, update nixos module and test accordingly
Date: Wed, 28 May 2025 14:20:07 +0000
Message-ID: <407644.rc2112045731@nixpkgs.nixlore.dev>
In-Reply-To: <407644.patch.0dd5cdaa3b05@nixpkgs.nixlore.dev>
References: <407644@nixpkgs.nixlore.dev> <407644.patch.0dd5cdaa3b05@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407644#discussion_r2112045731
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/headscale/default.nix b/pkgs/servers/headscale/default.nix
> @@ -1,6 +1,6 @@
>  {
>    lib,
> -  buildGoModule,
> +  buildGo124Module,

1.24 is the default. Any specific reason to specify this?
