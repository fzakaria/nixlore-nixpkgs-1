From: "tennox" <tennox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] task-keeper: init at 0.27.0
Date: Fri, 01 Nov 2024 17:49:03 +0000
Message-ID: <352935.rc1826123353@nixpkgs.nixlore.dev>
In-Reply-To: <352935.rc1826115670@nixpkgs.nixlore.dev>
References: <352935@nixpkgs.nixlore.dev> <352935.rc1826115670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352935#discussion_r1826123353
X-GitHub-Login: tennox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/task-keeper/package.nix b/pkgs/by-name/ta/task-keeper/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +    owner = "tennox";
> +    repo = "task-keeper";
> +    rev = "4e39d65d01c44b44ae9876d8a3cb37066ce9f3f7";
> +    hash = "sha256-l/sqYuFrSDJN4Y9NN2fpkEI7AWctezLRi/pNAkPmHRk=";
> +  };
> +
> +  cargoLock = {
> +    lockFile = "${./.}/Cargo.lock";

Oh, nice! :grin: 

Simplified this again by using cargoHash: https://github.com/NixOS/nixpkgs/commit/41b1f2152be7256bf0ecdef2755d7c58192f8fb1
