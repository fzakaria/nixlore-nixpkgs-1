From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafana-loki,promtail: 3.5.1 -> 3.5.2
Date: Sat, 12 Jul 2025 01:53:45 +0000
Message-ID: <424431.c3064496277@nixpkgs.nixlore.dev>
In-Reply-To: <424431@nixpkgs.nixlore.dev>
References: <424431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424431#issuecomment-3064496277
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~~bash
# nix-build -A grafana-loki.tests --system x86_64-linux
/nix/store/xhkannyirj69dd8xcgpk5fyv1q5b1r5m-vm-test-run-loki
/nix/store/1pq7m43ghw3gi7yks5bhrp0nm0pakb6m-grafana-loki-3.5.2-test-version

# nix-build -A grafana-loki.tests --system aarch64-linux
/nix/store/zd7kwm8mdxy0z3aamaqjdhbs4bc5ayh1-vm-test-run-loki
/nix/store/i7fjvgs1hnwhhcbqqn1r3n2ayfpf1c54-grafana-loki-3.5.2-test-version
~~~
