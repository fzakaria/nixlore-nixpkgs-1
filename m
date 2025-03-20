From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] forgejo-lts: 7.0.13 -> 7.0.14
Date: Thu, 20 Mar 2025 16:16:18 +0000
Message-ID: <391328.c2741002212@nixpkgs.nixlore.dev>
In-Reply-To: <391328@nixpkgs.nixlore.dev>
References: <391328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391328#issuecomment-2741002212
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```command
# nix-build -A forgejo-lts.tests --system aarch64-linux
/nix/store/i1zy05xfq9cdp0njgq0xxg4fga7p89m6-vm-test-run-forgejo-mysql
/nix/store/k8im13y368zn6s8rbgpjiv0giy883pa7-vm-test-run-forgejo-postgres
/nix/store/8897wgc40055ks3nzdynp3jfdlfbk8bg-vm-test-run-forgejo-sqlite3
```
