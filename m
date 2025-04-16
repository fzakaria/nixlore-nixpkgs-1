From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.memcached: migrate to runTest
Date: Wed, 16 Apr 2025 14:18:33 +0000
Message-ID: <399173.c2809743452@nixpkgs.nixlore.dev>
In-Reply-To: <399173@nixpkgs.nixlore.dev>
References: <399173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399173#issuecomment-2809743452
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test fails to evaluate:
```
error: undefined variable 'memcached'
       at /home/gaetan/.cache/nixpkgs-review/pr-399173/nixpkgs/nixos/tests/memcached.nix:15:54:
           14|           {
           15|             libraries = with pkgs.python3Packages; [ memcached ];
             |                                                      ^
           16|           }
```

While it is surely unrelated to this change, I would recommend you to fix it for this occasion.
