From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] memcached-exporter: init at 0.15.3
Date: Sun, 29 Jun 2025 07:58:34 +0000
Message-ID: <420752.rc2173638474@nixpkgs.nixlore.dev>
In-Reply-To: <420752.patch.55d6bce7d86e@nixpkgs.nixlore.dev>
References: <420752@nixpkgs.nixlore.dev> <420752.patch.55d6bce7d86e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420752#discussion_r2173638474
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/memcached-exporter/package.nix b/pkgs/by-name/me/memcached-exporter/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +    changelog = "https://github.com/prometheus/memcached_exporter/releases/tag/${src.tag}";
> +    description = "Exports metrics from memcached servers for consumption by Prometheus";
> +    homepage = "https://github.com/prometheus/memcached_exporter";
> +    license = lib.licenses.asl20;
> +    mainProgram = "memcached_exporter";
> +    teams = with lib.teams; [ deshaw ];
> +  };
> +}

```suggestion
})
```
