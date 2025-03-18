From: "antonmosich" <antonmosich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xeus: 3.2.0 -> 5.2.0
Date: Tue, 18 Mar 2025 11:47:18 +0000
Message-ID: <385730.c2732918321@nixpkgs.nixlore.dev>
In-Reply-To: <385730@nixpkgs.nixlore.dev>
References: <385730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385730#issuecomment-2732918321
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, your update breaks `xeus-cling` currently, which you could fix via "pinning" `xeus` to 3.2.0 in `pkgs/applications/editors/jupyter-kernels/xeus-cling/xeus-cling.nix` similar to the `argparse_2_9` already in there.
See also this comment: https://github.com/NixOS/nixpkgs/pull/365702#issuecomment-2692768981
Edit: you could also change the update to 5.2.0 (now you can just `nix-shell maintainers/scripts/update.nix --argstr package xeus` to do that).
