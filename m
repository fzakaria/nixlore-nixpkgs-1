From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] colmap: 3.7 -> 3.9.1 + cuda build fix
Date: Sun, 07 Jul 2024 23:08:33 +0000
Message-ID: <308521.c2212608084@nixpkgs.nixlore.dev>
In-Reply-To: <308521@nixpkgs.nixlore.dev>
References: <308521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308521#issuecomment-2212608084
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 308521 --extra-nixpkgs-config '{ allowInsecurePredicate = x: true; }'` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- colmapWithCuda

  1 package built:

- colmap
```
  /nix/store/2p1sq1nr09xr3xb1a9lrjgdanvk1aakb-binutils-2.42/bin/ld: cannot
  find -lcudadevrt: No such file or directory

  /nix/store/2p1sq1nr09xr3xb1a9lrjgdanvk1aakb-binutils-2.42/bin/ld: cannot
  find -lcudart_static: No such file or directory
```
