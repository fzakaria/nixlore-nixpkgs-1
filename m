From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.kanboard: migrate to runTest
Date: Thu, 03 Apr 2025 07:37:42 +0000
Message-ID: <393333.rc2026386365@nixpkgs.nixlore.dev>
In-Reply-To: <393333.rc2026317015@nixpkgs.nixlore.dev>
References: <393333@nixpkgs.nixlore.dev> <393333.rc2026317015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393333#discussion_r2026386365
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -656,7 +656,7 @@ in
>    jotta-cli = handleTest ./jotta-cli.nix { };
>    k3s = handleTest ./k3s { };
>    kafka = handleTest ./kafka.nix { };
> -  kanboard = handleTest ./web-apps/kanboard.nix { };
> +  kanboard = runTest ./web-apps/kanboard.nix { };

sorry for my careless, fixed
