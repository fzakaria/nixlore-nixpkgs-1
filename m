From: "gauravjuvekar" <gauravjuvekar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-audit: 0.20.0 -> 0.20.1
Date: Mon, 19 Aug 2024 09:39:34 +0000
Message-ID: <335192.c2296125202@nixpkgs.nixlore.dev>
In-Reply-To: <335192@nixpkgs.nixlore.dev>
References: <335192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335192#issuecomment-2296125202
X-GitHub-Login: gauravjuvekar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep. I've verified it builds for x86_64-linux locally just now with https://github.com/gauravjuvekar/homemanager_common/commit/7fb8e1f96a8799d94054b119ea5388fc69dd7868

```
$ nix build github:NixOS/nixpkgs/6cb5757dce96718ad47108f0a5a3ff1b2b9b96c2#cargo-audit
$ readlink -f result
/nix/store/vvg8axqpc3aci5qh3k2vbnwvdccmdnqy-cargo-audit-0.20.1
```
