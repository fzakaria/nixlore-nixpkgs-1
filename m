From: "eskytthe" <eskytthe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-redis-exporter: 1.55.0 -> 1.56.0
Date: Fri, 29 Dec 2023 10:54:26 +0000
Message-ID: <277277.r1798824758@nixpkgs.nixlore.dev>
In-Reply-To: <277277@nixpkgs.nixlore.dev>
References: <277277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277277#pullrequestreview-1798824758
X-GitHub-Login: eskytthe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Approved - output from nixpkgs-review:

```
nix run nixpkgs#nixpkgs-review pr 277277
....
[nix-shell:~/.cache/nixpkgs-review/pr-277277]$ results/prometheus-redis-exporter/bin/redis_exporter --help
Usage of results/prometheus-redis-exporter/bin/redis_exporter:
  -check-key-groups string
    	Comma separated list of lua regex for grouping keys
  -check-keys string
    	Comma separated list of key-patterns to export value and length/size, searched for with SCAN
```

Reviewed-by: eskytthe <eskytthe@users.noreply.github.com>
