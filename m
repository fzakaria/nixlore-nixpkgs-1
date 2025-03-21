From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] froide-govplan: init at 0-unstable-2025-01-27
Date: Fri, 21 Mar 2025 12:35:41 +0000
Message-ID: <349750.rc2007493464@nixpkgs.nixlore.dev>
In-Reply-To: <349750.patch.4d32c67c73a9@nixpkgs.nixlore.dev>
References: <349750@nixpkgs.nixlore.dev> <349750.patch.4d32c67c73a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349750#discussion_r2007493464
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -411,6 +411,7 @@ in {
>    freetube = discoverTests (import ./freetube.nix);
>    freshrss = handleTest ./freshrss {};
>    frigate = runTest ./frigate.nix;
> +  froide-govplan = handleTest ./web-apps/froide-govplan.nix {};

Use `runTest` instead please.
