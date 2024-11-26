From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stract: init at version 0-unstable-2024-09-14
Date: Tue, 26 Nov 2024 00:20:25 +0000
Message-ID: <343811.rc1857502648@nixpkgs.nixlore.dev>
In-Reply-To: <343811.rc1815493476@nixpkgs.nixlore.dev>
References: <343811@nixpkgs.nixlore.dev> <343811.rc1815493476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343811#discussion_r1857502648
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stract/package.nix b/pkgs/by-name/st/stract/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +    repo = "stract";
> +    rev = "21d28ea86d9ff19ccb4c25b1bdde67e5ec302d79";
> +    hash = "sha256-7Uvo5+saxwTMQjfDliyOYC6j6LbpMf/FiONfX38xepI=";
> +  };
> +
> +  cargoHash = "sha256-7Skbeeev/xBAhlcyOsYpDJB9LnZpT66D0Fu1I/jIBso=";
> +
> +  cargoDepsName = pname;

Hm, why not?
