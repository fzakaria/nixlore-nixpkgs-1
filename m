From: "dylex" <dylex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alembic: 1.8.6 -> 1.8.7
Date: Wed, 20 Nov 2024 19:00:34 +0000
Message-ID: <346994.c2489335980@nixpkgs.nixlore.dev>
In-Reply-To: <346994@nixpkgs.nixlore.dev>
References: <346994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346994#issuecomment-2489335980
X-GitHub-Login: dylex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since this I'm getting:
```
trying https://github.com/alembic/alembic/archive/1.8.7.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
100  911k    0  911k    0     0  2140k      0 --:--:-- --:--:-- --:--:-- 7457k
unpacking source archive /dev/shm/nix-build-source.drv-0/1.8.7.tar.gz
error: hash mismatch in fixed-output derivation '/mnt/sw/nix/store/0a3pd48m3rhmhk5dzdbd606qjqch61hh-source.drv':
         specified: sha256-PuVN5Ytls58G2BmwCHUHiMQ0rolH98Hlw/pp7cvpiAg=
            got:    sha256-EJZvbaGP9aea/UvcXmFbI3Y2/xTkdqORdzyz5ch931A=
```
