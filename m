From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] desed: init at 1.2.1
Date: Thu, 05 Sep 2024 12:34:56 +0000
Message-ID: <339759.rc1745411769@nixpkgs.nixlore.dev>
In-Reply-To: <339759.patch.a52dac7c2ffe@nixpkgs.nixlore.dev>
References: <339759@nixpkgs.nixlore.dev> <339759.patch.a52dac7c2ffe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339759#discussion_r1745411769
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/desed/package.nix b/pkgs/by-name/de/desed/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +    repo = "desed";
> +    rev = "v${version}";
> +    hash = "sha256-vmv9VAfhScVY6Kt+jblCebCMJ+3yCojgK3mLszjembY=";
> +  };
> +
> +  cargoPatches = [
> +    ./cargo-lock.patch
> +  ];

Contact upstream if they can add Cargo.lock.

If can't, use lockFile instead. Patch is meaningless.
