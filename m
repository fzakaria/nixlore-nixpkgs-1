From: "stehessel" <stehessel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vals: 0.28.0 -> 0.28.1
Date: Sun, 22 Oct 2023 11:43:40 +0000
Message-ID: <262653.r1691419345@nixpkgs.nixlore.dev>
In-Reply-To: <262653@nixpkgs.nixlore.dev>
References: <262653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262653#pullrequestreview-1691419345
X-GitHub-Login: stehessel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Tests are failing
```
       > go: downloading github.com/cloudflare/circl v1.3.3
       > go: downloading github.com/google/s2a-go v0.1.7
       > go: downloading github.com/googleapis/enterprise-certificate-proxy v0.2.5
       > go: downloading golang.org/x/sync v0.3.0
       > go: updates to go.mod needed; to update it:
       >        go mod tidy
       For full logs, run 'nix log /nix/store/vz8idimajk5n067p784rj3lic5jvc2lx-vals-0.28.1-go-modules.drv'.
error: 1 dependencies of derivation '/nix/store/09qpc05h6qv36k2iby0kxglhj2s9qmas-vals-0.28.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/k0vyc21g9xyi0hkwxd3i10x1mlnihpvm-vals-0.28.1-test-version.drv' failed to build
error: build of '/nix/store/09qpc05h6qv36k2iby0kxglhj2s9qmas-vals-0.28.1.drv
```
