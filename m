From: "Guanran928" <Guanran928@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] _64gram: 1.1.16 -> 1.1.17
Date: Wed, 10 Apr 2024 22:44:06 +0000
Message-ID: <303071.c2048555178@nixpkgs.nixlore.dev>
In-Reply-To: <303071@nixpkgs.nixlore.dev>
References: <303071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303071#issuecomment-2048555178
X-GitHub-Login: Guanran928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
~
❯ nix build github:NixOS/nixpkgs/pull/303071/head#_64gram
error: hash mismatch in fixed-output derivation '/nix/store/dzhwj73277cvxd85h8ff1m6k7kn1pc8i-source.drv':
         specified: sha256-QWHC1NAAKpH9zU7cplCW2rNYckY87bpU7MEZ1ytSi58=
            got:    sha256-Q1WdPnOMTQgRKUthYJJyHuGWCP9u0lkIWxVXLIiGTBQ=
error: 1 dependencies of derivation '/nix/store/p6lh96j17dbqmx4bdwgwjlq0rvhvr9kj-64gram-1.1.17.drv' failed to build
```

Got this while trying to test it
