From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bookstack: 24.12.1 -> 25.05.1, nixos/bookstack: refactor, nixosTests.bookstack: init
Date: Tue, 18 Mar 2025 17:08:15 +0000
Message-ID: <389071.rc2001540695@nixpkgs.nixlore.dev>
In-Reply-To: <389071.patch.c75204d91186@nixpkgs.nixlore.dev>
References: <389071@nixpkgs.nixlore.dev> <389071.patch.c75204d91186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389071#discussion_r2001540695
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/bookstack.nix b/nixos/modules/services/web-apps/bookstack.nix
> @@ -69,139 +230,129 @@ in {
> [...]
> +            lib.types.str
> +            lib.types.int
> +            lib.types.bool
> +          ]
> +        );
> +        options = {
> +          DB_PORT = lib.mkOption {
> +            type = lib.types.int;

```suggestion
            type = lib.types.port;
```
