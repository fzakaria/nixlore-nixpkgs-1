From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/top-level/release.nix: expose `.build` as a direct jobset for hydra
Date: Sun, 28 Jan 2024 11:59:02 +0000
Message-ID: <284090.c1913571683@nixpkgs.nixlore.dev>
In-Reply-To: <284090@nixpkgs.nixlore.dev>
References: <284090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284090#issuecomment-1913571683
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good question! 45c7dd7d98f1466b3d631444f71b441a48ccd54c in `2015` added `dist` that explicitly lists all the files expected to land on `tarballs.nixos.org` to mirror what `${.build}/on-server/*` build should contain. I think removing `.dist` makes sense.
