From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] contracts: init
Date: Sun, 26 Apr 2026 12:56:23 +0000
Message-ID: <506343.rc3143506195@nixpkgs.nixlore.dev>
In-Reply-To: <506343.rc3140258127@nixpkgs.nixlore.dev>
References: <506343@nixpkgs.nixlore.dev> <506343.rc3140258127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506343#discussion_r3143506195
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260426125623.vqd4LdkxKbTVzVQ4W3Z3OZ5NvQEq8O94ai0yjbC-iyM@z>

> diff --git a/nixos/tests/contracts/chaining.nix b/nixos/tests/contracts/chaining.nix
> @@ -0,0 +1,141 @@
> +# Tests contract chaining: a provider that is also a consumer.
> +#
> +# Chain: webapp <- databaseConnection <- fileSecrets
> +#
> +# - `webapp` (consumer): requests a database connection via the
> +#   `databaseConnection` contract and reads `result.connectionString`.

you can, yes
