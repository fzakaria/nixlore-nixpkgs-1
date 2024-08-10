From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313: 3.13.0b4 -> 3.13.0rc1
Date: Sat, 10 Aug 2024 12:23:33 +0000
Message-ID: <331511.r2231428920@nixpkgs.nixlore.dev>
In-Reply-To: <331511@nixpkgs.nixlore.dev>
References: <331511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331511#pullrequestreview-2231428920
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

All tests passed except mypy, which does not yet support 3.13.
The freethreading build has been failing for some time and needs to be fixed.

```
python3> touch: cannot touch '/nix/store/ssl2m9b8ns1mqbpf5akvpbm91cc7jj4b-python3-3.13.0b4/lib/python3.13/test/__init__.py': No such file or directory
```
https://github.com/NixOS/nixpkgs/blob/8987be1fef03440514ebf3b0b60e0c44fc13eb6c/pkgs/development/interpreters/python/cpython/default.nix#L522

Reviewed-by: natsukium <natsukium@users.noreply.github.com>
