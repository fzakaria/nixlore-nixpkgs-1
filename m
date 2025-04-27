From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] cargo-tauri: 2.4.1 -> 2.5.0
Date: Sun, 27 Apr 2025 07:57:45 +0000
Message-ID: <401601.c2833279565@nixpkgs.nixlore.dev>
In-Reply-To: <401601@nixpkgs.nixlore.dev>
References: <401601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401601#issuecomment-2833279565
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I build the passthru tests, I get a hash mismatch. Is that expected?

```
error: hash mismatch in fixed-output derivation '/nix/store/c58cdwdll1givv4b5v5fqj11pzrmar9q-test-app-pnpm-deps.drv':
        likely URL: (unknown)
         specified: sha256-plANa/+9YEQ4ipgdQ7QzPyxgz6eDCBhO7qFlxK6Ab58=
            got:    sha256-BY75Y1J78p5sIe8r2nLmysDes7821tg3ZAcdqBCPzqc=
```
