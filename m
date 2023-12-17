From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] outline: 0.73.1 -> 0.74.0
Date: Sun, 17 Dec 2023 18:19:59 +0000
Message-ID: <275007.rc1429233642@nixpkgs.nixlore.dev>
In-Reply-To: <275007.rc1429215964@nixpkgs.nixlore.dev>
References: <275007@nixpkgs.nixlore.dev> <275007.rc1429215964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275007#discussion_r1429233642
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/outline/default.nix b/pkgs/servers/web-apps/outline/default.nix
> @@ -11,21 +11,21 @@
> [...]
>  
>    nativeBuildInputs = [ makeWrapper prefetch-yarn-deps ];
>    buildInputs = [ yarn nodejs ];
>  
>    yarnOfflineCache = fetchYarnDeps {
>      yarnLock = "${src}/yarn.lock";
> -    hash = "sha256-TRZlkDe7ARLGmfw5a0Dw9hSBRhqWvOfuBfPZ5/Bt/TI=";
> +    hash = "sha256-yrCohOgZdqrzuuaTx+exs/aPABN6Ng2Ok763L0KTWIc=";

updated from the one in ofborg's output to keep moving forward, my invocation must be incorrect: `nix hash file --sri --type sha256 yarn.lock`
