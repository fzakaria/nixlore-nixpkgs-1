From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elixir-ls: 0.18.1 -> 0.19.0
Date: Mon, 22 Jan 2024 12:21:57 +0000
Message-ID: <282842.rc1461783434@nixpkgs.nixlore.dev>
In-Reply-To: <282842.rc1461753872@nixpkgs.nixlore.dev>
References: <282842@nixpkgs.nixlore.dev> <282842.rc1461753872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282842#discussion_r1461783434
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/beam-modules/elixir-ls/default.nix b/pkgs/development/beam-modules/elixir-ls/default.nix
> @@ -21,7 +21,7 @@ mixRelease {
>    mixFodDeps = fetchMixDeps {
>      pname = "mix-deps-${pname}";
>      inherit src version elixir;
> -    hash = "sha256-q4VKtGxrRaAhtNIJFjNN7tF+HFgU/UX9sKq0BkOIiQI=";
> +    hash = "sha256-yxcUljclKKVFbY6iUphnTUSqMPpsEiPcw4yUs6atU0c=";
>    };
>  
>    # elixir-ls is an umbrella app

it indeed looks like it does
https://github.com/elixir-lsp/elixir-ls/blob/master/scripts/launch.sh#L108
since this is not as straightforward as expected, let's just merge the PR as is for now and leave this riddle for someone else to figure out.
