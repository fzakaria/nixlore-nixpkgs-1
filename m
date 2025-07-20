From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] glibc: 2.40-66 -> 2.42-47
Date: Sun, 20 Jul 2025 08:58:43 +0000
Message-ID: <379542.c3094370271@nixpkgs.nixlore.dev>
In-Reply-To: <379542@nixpkgs.nixlore.dev>
References: <379542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379542#issuecomment-3094370271
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Will need a 2a9a83e489e867280f65ae00fc61dc14be1de883 revert:

```
$ nix build --no-link github:NixOS/nixpkgs/pull/379542/merge#glibc -L
...
glibc> substituteStream() in derivation glibc-2.41-63: ERROR: pattern ATTRIBUTE_REPRODUCIBLE doesn't match anything in file 'timezone/zic.c'
```
