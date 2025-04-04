From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] postgresql: always build with JIT enabled
Date: Fri, 04 Apr 2025 20:33:12 +0000
Message-ID: <391950.rc2029403550@nixpkgs.nixlore.dev>
In-Reply-To: <391950.rc2024288235@nixpkgs.nixlore.dev>
References: <391950@nixpkgs.nixlore.dev> <391950.rc2024288235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391950#discussion_r2029403550
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/generic.nix b/pkgs/servers/sql/postgresql/generic.nix
> @@ -214,6 +215,7 @@ let
>              "out"
>              "dev"
>              "doc"
> +            "jit"

Ah, we need to add this check for the **jit** output as well, now that we moved the relevant code there.
