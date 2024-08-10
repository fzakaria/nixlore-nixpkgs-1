From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.lox: init at 0.12.0
Date: Sat, 10 Aug 2024 02:13:35 +0000
Message-ID: <331174.rc1712484773@nixpkgs.nixlore.dev>
In-Reply-To: <331174.patch.73ed2b1a298e@nixpkgs.nixlore.dev>
References: <331174@nixpkgs.nixlore.dev> <331174.patch.73ed2b1a298e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331174#discussion_r1712484773
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/lox/default.nix b/pkgs/development/python-modules/lox/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +
> +  pythonImportsCheck = [ "lox" ];
> +
> +  disabledTests = [
> +    # Benchmark, performanc testing
> +    "test_perf_lock"
> +    "test_perf_qlock"
> +  ];

```suggestion
    # timing sensitive testing
    test_bathroom_example
    test_RWLock_r
  ];
```
reported by ofborg
