From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql_14: fix build
Date: Wed, 25 Dec 2024 11:26:11 +0000
Message-ID: <368091.c2561847686@nixpkgs.nixlore.dev>
In-Reply-To: <368091@nixpkgs.nixlore.dev>
References: <368091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368091#issuecomment-2561847686
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

try flakes

```
nix build github:nixos/nixpkgs/87060a022a39438d025221bb6848fa2e4ffb113d#postgresql_14
```

i get same output hash

```
[kirillvr@osaka:~/nixpkgs]$ ls -lah result
lrwxrwxrwx 1 kirillvr users 60 Dec 25 20:25 result -> /nix/store/m9vb40xxr6gckjzpfxnqcmjqsks2gx03-postgresql-14.15
```
