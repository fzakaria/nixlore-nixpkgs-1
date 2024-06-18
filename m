From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.dgl: init at 1.1.3
Date: Tue, 18 Jun 2024 13:33:01 +0000
Message-ID: <319786.rc1644477507@nixpkgs.nixlore.dev>
In-Reply-To: <319786.patch.dc015d675fec@nixpkgs.nixlore.dev>
References: <319786@nixpkgs.nixlore.dev> <319786.patch.dc015d675fec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319786#discussion_r1644477507
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dgl/default.nix b/pkgs/development/python-modules/dgl/default.nix
> @@ -0,0 +1,261 @@
> [...]
> +    "test_saint[edge-4]"
> +    "test_saint[node-0]"
> +    "test_saint[node-4]"
> +    "test_saint[walk-0]"
> +    "test_saint[walk-4]"
> +    "test_shadow[0]"
> +    "test_shadow[4]"
> +    "test_sparse_opt"

```suggestion
    "test_cluster_gcn"
    "test_dataloader_worker_init_fn"
    "test_graph_dataloader"
    "test_saint"
    "test_shadow"
    "test_sparse_opt"
```
It is not necessary to list all of the parameters.

> You can use the -k command line option to specify an expression which implements a substring match on the test names instead of the exact match on markers that -m provides.
https://docs.pytest.org/en/7.1.x/example/markers.html#using-k-expr-to-select-tests-based-on-their-name
