From: "ConnorNelson" <ConnorNelson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.angrop: remove progressbar dependency
Date: Wed, 12 Mar 2025 19:11:06 +0000
Message-ID: <389318.c2718860373@nixpkgs.nixlore.dev>
In-Reply-To: <389318@nixpkgs.nixlore.dev>
References: <389318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389318#issuecomment-2718860373
X-GitHub-Login: ConnorNelson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package no longer depends on progressbar (https://github.com/angr/angrop/blob/master/setup.cfg).

Removing this unnecessary dependency helps prevent conflicts:
```
python3> error: collision between `/nix/store/kc0vjsvwkz3ird0yhyzxqk6wg04wx4qh-python3.12-progressbar-2.5/lib/python3.12/site-packages/progressbar/widgets.py' and `/nix/store/g8rdi9iqhk9csd7f6c74n30y6423gckr-python3.12-progressbar2-4.5.0/lib/python3.12/site-packages/progressbar/widgets.py'
```
