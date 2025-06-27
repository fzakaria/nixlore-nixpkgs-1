From: "andrew-isakov" <andrew-isakov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild-ng: fix test failure introduced in #420352
Date: Fri, 27 Jun 2025 12:09:25 +0000
Message-ID: <420495.c3012799884@nixpkgs.nixlore.dev>
In-Reply-To: <420495@nixpkgs.nixlore.dev>
References: <420495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420495#issuecomment-3012799884
X-GitHub-Login: andrew-isakov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
• Updated input 'nixpkgs':
    'github:NixOS/nixpkgs/31d8e6535b6b8c86629f3f02583fecf129e1618b?narHash=sha256-QMo7JbgBYDWmFLPW81CdcFSE0Y/8yVNk4BJGE44SR8M%3D' (2025-06-27)
  → 'github:NixOS/nixpkgs/4933e72bb9aac4148a2cf0d35f74ed35fd703807?narHash=sha256-EB%2BQjlk6yrc6DoehoRAKNFekKqAec60zvDaroqgJdiY%3D' (2025-06-27)
debug: nixos_rebuild.process: calling run with args=['nix', '--extra-experimental-features', 'nix-command flakes', 'build', '--print-out-paths', '/etc/nixos#nixosConfigurations."andrew".config.system.build.nixos-rebuild', '-v', '--max-jobs', '2', '--cores', '4', '--impure', '--no-link'], kwargs={'stdout': -1}, extra_env=None
debug: nixos_rebuild.process: captured output with stdout='/nix/store/zylc3x03m7r0sljs4h7vz36m5b4ah5j1-nixos-rebuild-ng-0.0.0\n', stderr=None
building the system configuration...
debug: nixos_rebuild.process: calling run with args=['nix', '--extra-experimental-features', 'nix-command flakes', 'build', '--print-out-paths', '/etc/nixos#nixosConfigurations."andrew".config.system.build.toplevel', '-v', '--max-jobs', '2', '--cores', '4', '--impure', '--no-link'], kwargs={'stdout': -1}, extra_env=None
```
from master. rebuilded.
