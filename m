From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [release-25.05] grafana-loki: 3.4.4 -> 3.4.5
Date: Sat, 12 Jul 2025 02:11:02 +0000
Message-ID: <424432.c3064509424@nixpkgs.nixlore.dev>
In-Reply-To: <424432@nixpkgs.nixlore.dev>
References: <424432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424432#issuecomment-3064509424
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```bash
# nix-build -A grafana-loki.tests --system x86_64-linux
/nix/store/cdrs0z80381vpq2rlp26wp8g4scr8251-vm-test-run-loki
/nix/store/rjnx88dc2z52aah2b6gsq35in0acqpv0-grafana-loki-3.4.5-test-version

# nix-build -A grafana-loki.tests --system aarch64-linux
/nix/store/hh12lm4c9m0599c2mh4n3sylhzqw9a0p-vm-test-run-loki
/nix/store/966fkn0nz2xg9lb5mj4d4ixbidgyrmv4-grafana-loki-3.4.5-test-version
```
