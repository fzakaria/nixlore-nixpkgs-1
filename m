From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ejabberd: ensure erlang cookie is made
Date: Sat, 25 Nov 2023 23:22:12 +0000
Message-ID: <269908.c1826440976@nixpkgs.nixlore.dev>
In-Reply-To: <269908@nixpkgs.nixlore.dev>
References: <269908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269908#issuecomment-1826440976
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The hydra failure can be reproduced with
`stress -c 24 -i 2 -m 2 -d 2` change 24 to your cores
`nix build ".#nixosTests.ejabberd" --option cores 1 --rebuild`
