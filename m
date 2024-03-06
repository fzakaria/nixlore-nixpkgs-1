From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tenki: init at 1.4.0
Date: Wed, 06 Mar 2024 11:49:19 +0000
Message-ID: <293674.c1980697883@nixpkgs.nixlore.dev>
In-Reply-To: <293674@nixpkgs.nixlore.dev>
References: <293674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293674#issuecomment-1980697883
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 293674` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- tenki

During `nixpgs-review` the following error appeared for me:
```
error: hash mismatch in fixed-output derivation '/nix/store/x21fln4plbzch5mxi2y8hna6xmf1dyjs-tenki-1.4.0-vendor.tar.gz.drv':
         specified: sha256-AMJfqH4rbbZ6UshPgczofOQP4ftky0Y5UAl7xGdOMko=
            got:    sha256-R6Bfk3kW8721Q++dSY4u7AbUukBT0PODfFXsXuugWdk=
error: 1 dependencies of derivation '/nix/store/89xzy49axxw04rgwfzwbc4935nsw88xw-tenki-1.4.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ybd4kwdv4dlbs6dwdsazyyv1a5y41ws9-review-shell.drv' failed to build
```
Can you double check the hash, @iynaix ?
