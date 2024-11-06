From: "MilesCranmer" <MilesCranmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rip2: init at 0.9.0
Date: Wed, 06 Nov 2024 11:22:45 +0000
Message-ID: <353742.rc1830853552@nixpkgs.nixlore.dev>
In-Reply-To: <353742.rc1830763785@nixpkgs.nixlore.dev>
References: <353742@nixpkgs.nixlore.dev> <353742.rc1830763785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353742#discussion_r1830853552
X-GitHub-Login: MilesCranmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/rip2/package.nix b/pkgs/by-name/ri/rip2/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +    owner = "MilesCranmer";
> +    repo = pname;
> +    rev = version;
> +    hash = "sha256-9leLWfPilDQHzQRzTUjAFt9olTPEL4GcQgYFWZu3dug=";
> +  };
> +
> +  cargoLock = {
> +    lockFile = ./Cargo.lock;

Saw some other packages do this. Wasn’t sure what the best practice was
