From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rdt-client: init at 2.0.112
Date: Fri, 23 May 2025 16:04:50 +0000
Message-ID: <409140.rc2104911631@nixpkgs.nixlore.dev>
In-Reply-To: <409140.patch.c511669f332d@nixpkgs.nixlore.dev>
References: <409140@nixpkgs.nixlore.dev> <409140.patch.c511669f332d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409140#discussion_r2104911631
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -1165,6 +1165,7 @@ in
>    restic-rest-server = handleTest ./restic-rest-server.nix { };
>    restic = handleTest ./restic.nix { };
>    retroarch = handleTest ./retroarch.nix { };
> +  rdt-client = runTest ./rdt-client.nix;
>    rke2 = handleTestOn [ "aarch64-linux" "x86_64-linux" ] ./rke2 { };

This should be a few more lines up, `d` comes before `e` ;)
