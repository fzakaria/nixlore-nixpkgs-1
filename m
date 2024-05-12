From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sherlock: unstable-2023-10-06 -> unstable-2024-05-12
Date: Sun, 12 May 2024 15:19:34 +0000
Message-ID: <311087.c2106288181@nixpkgs.nixlore.dev>
In-Reply-To: <311087@nixpkgs.nixlore.dev>
References: <311087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311087#issuecomment-2106288181
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is called [unstable-updater.nix](https://github.com/NixOS/nixpkgs/blob/5a1112cb087b1d2ebec6a33657cb6aca12be3bc1/pkgs/common-updater/unstable-updater.nix). It's not well documented, you see.. but it can be used like [this](https://github.com/NixOS/nixpkgs/pull/310859/commits/1ca55c244030546dc1e2ce4df762a58f5164aefd), by setting `passthru.updateScript`.

To run the update script, or any update script in nixpkgs for that matter.
```bash
nix-shell maintainers/scripts/update.nix --argstr package hello-world
```

General documentation is in the [nixpkgs manual](https://nixos.org/manual/nixpkgs/unstable/). Utilise your browser's search function to navigate this.
