From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ripgrep: 13.0.0 -> 14.0.1
Date: Mon, 27 Nov 2023 00:00:50 +0000
Message-ID: <270281.rc1405513835@nixpkgs.nixlore.dev>
In-Reply-To: <270281.patch.9c04c7fda57f@nixpkgs.nixlore.dev>
References: <270281@nixpkgs.nixlore.dev> <270281.patch.9c04c7fda57f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270281#discussion_r1405513835
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/ripgrep/default.nix b/pkgs/tools/text/ripgrep/default.nix
> @@ -11,29 +10,32 @@
> [...]
> -    sha256 = "0pdcjzfi0fclbzmmf701fdizb95iw427vy3m1svy6gdn2zwj3ldr";
> +    sha256 = "sha256-yVRjOwifxjxuvuwF2d7QCNb7PaT3ELoGP34T2RE1ZVY=";
>    };
>  
> -  cargoSha256 = "1kfdgh8dra4jxgcdb0lln5wwrimz0dpp33bq3h7jgs8ngaq2a9wp";
> +  cargoSha256 = "sha256-c4rJYZkAa8vqw3/ccOjGMoyzqq7CVDAMOme9/ORmx9M=";
>  
> -  nativeBuildInputs = [ asciidoctor installShellFiles ]

Love it when a build dependency vanishes.
