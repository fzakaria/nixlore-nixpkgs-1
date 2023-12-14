From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mesa: 23.1.7 -> 23.3.1, bump patches
Date: Thu, 14 Dec 2023 10:55:08 +0000
Message-ID: <274177.r1781557969@nixpkgs.nixlore.dev>
In-Reply-To: <274177@nixpkgs.nixlore.dev>
References: <274177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274177#pullrequestreview-1781557969
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Cherry-picked this over `nixos-unstable`, it builds:
```
╰─λ nix build .#mesa .#pkgsi686Linux.mesa --print-out-paths
/nix/store/9nnba589wbzw0bf81dksi53i88qvjhx4-mesa-23.3.1
/nix/store/b42msnpay8amjlg7imqq120halkxzp2m-mesa-23.3.1
```

Diff LGTM (rebased patches + nix), very similar to what I use to build mesa from git right now and pretty much works.

Reviewed-by: PedroHLC <PedroHLC@users.noreply.github.com>
