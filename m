From: "0x61nas" <0x61nas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flawz: init at 0.2.0
Date: Fri, 24 May 2024 17:21:04 +0000
Message-ID: <312751.rc1613799971@nixpkgs.nixlore.dev>
In-Reply-To: <312751.rc1613664872@nixpkgs.nixlore.dev>
References: <312751@nixpkgs.nixlore.dev> <312751.rc1613664872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312751#discussion_r1613799971
X-GitHub-Login: 0x61nas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flawz/package.nix b/pkgs/by-name/fl/flawz/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +    hash = "sha256-cMieoxyTk+B4UkT/GFemnouvtVlhukmtu5e9S7KjM0k=";
> +  };
> +
> +  cargoHash = "sha256-oz8jA2p2dHHryGbgAEtBPSxQSKQiLHbpfMFdo1LjWos=";
> +
> +  nativeBuildInputs = [ pkg-config installShellFiles ];
> +
> +  buildInputs = [ openssl sqlite ];

am a poor guy, i can't test this, but seems reasonable tho.

i see that there a CI's jobs related to `darwin` but it takes a long times to run, and i sorta wanna get this pr merged so i can start package another packages
