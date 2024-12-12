From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] forgejo: 9.0.2 -> 9.0.3, forgejo-lts: 7.0.11 -> 7.0.12
Date: Thu, 12 Dec 2024 22:31:59 +0000
Message-ID: <364715.c2540141743@nixpkgs.nixlore.dev>
In-Reply-To: <364715@nixpkgs.nixlore.dev>
References: <364715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364715#issuecomment-2540141743
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tests pass on x86_64-linux
```
# nix-build -A forgejo.tests -A forgejo-lts.tests
/nix/store/3gkbdf52ar6622lfp5d80xsnjy5wv97j-vm-test-run-forgejo-mysql
/nix/store/wrwvmjnmy8n2cbb06ffy6x0ggqi45sy8-vm-test-run-forgejo-postgres
/nix/store/i9fdaxmfk8i190m78rzpnqdf60gqiv4d-vm-test-run-forgejo-sqlite3
/nix/store/2pfjpzmmx4zmjpqai9b9bwwlia2s8fh1-vm-test-run-forgejo-mysql
/nix/store/xczhbr3qx8kn81i9kvlwqry7s7jkd0i2-vm-test-run-forgejo-postgres
/nix/store/wkwmq37k14w5rr33sam1hagprpcadlj0-vm-test-run-forgejo-sqlite3
```
