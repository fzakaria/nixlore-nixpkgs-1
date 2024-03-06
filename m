From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clipse: init at 0.0.6
Date: Wed, 06 Mar 2024 13:48:33 +0000
Message-ID: <293722.c1980916447@nixpkgs.nixlore.dev>
In-Reply-To: <293722@nixpkgs.nixlore.dev>
References: <293722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293722#issuecomment-1980916447
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 293722` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- clipse

The changes look good to me, well done @savedra1. Unfortunately `nixpkgs-review` failed for me with the following error:
```
error: hash mismatch in fixed-output derivation '/nix/store/4ifzvjpy95bw8j18d8l8xj57k9d4y5wr-source.drv':
         specified: sha256-zCsSfnZbhOYe1ysnGFO6VYZKVYCNZY0DvP2FB3EXFDM=
            got:    sha256-DLvYTPlLkp98zCzmbeL68B7mHl7RY3ee9rL30vYm5Ow=
error: 1 dependencies of derivation '/nix/store/9cbnn63panpmv6hy9648w4xk5794gmwn-clipse-0.0.6.drv' failed to build
error: 1 dependencies of derivation '/nix/store/i8svp3i5mi8835hzczrdy2v82rpzd9dq-review-shell.drv' failed to build
```
Could you look into the hash mismatch?
