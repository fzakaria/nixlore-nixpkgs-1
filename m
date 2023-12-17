From: "xanderio" <xanderio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] outline: 0.73.1 -> 0.74.0
Date: Sun, 17 Dec 2023 17:16:34 +0000
Message-ID: <275007.rc1429215964@nixpkgs.nixlore.dev>
In-Reply-To: <275007.patch.ac345ff39069@nixpkgs.nixlore.dev>
References: <275007@nixpkgs.nixlore.dev> <275007.patch.ac345ff39069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275007#discussion_r1429215964
X-GitHub-Login: xanderio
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

This hash seems incorrect as ofborg fails do to getting a different hash. https://logs.ofborg.org/?key=nixos/nixpkgs.275007&attempt_id=8f85beb2-b1df-4a5e-9945-109964c44d6c
