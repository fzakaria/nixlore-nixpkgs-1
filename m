From: "eskytthe" <eskytthe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-23.11] prometheus-redis-exporter: 1.55.0 -> 1.56.0
Date: Fri, 29 Dec 2023 13:41:23 +0000
Message-ID: <277532.r1799002838@nixpkgs.nixlore.dev>
In-Reply-To: <277532@nixpkgs.nixlore.dev>
References: <277532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277532#pullrequestreview-1799002838
X-GitHub-Login: eskytthe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

ok with nixpkgs-review
```
nix run nixpkgs#nixpkgs-review pr 277532
...
[nix-shell:~/.cache/nixpkgs-review/pr-277532]$ results/prometheus-redis-exporter/bin/redis_exporter --help
Usage of results/prometheus-redis-exporter/bin/redis_exporter:
  -check-key-groups string
    	Comma separated list of lua regex for grouping keys
```

Reviewed-by: eskytthe <eskytthe@users.noreply.github.com>
