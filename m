From: "pimeys" <pimeys@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Latest nixos unstable fails to build udev-rules
Date: Sun, 20 Oct 2024 10:07:16 +0000
Message-ID: <349975.c2424800486@nixpkgs.nixlore.dev>
In-Reply-To: <349975@nixpkgs.nixlore.dev>
References: <349975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349975#issuecomment-2424800486
X-GitHub-Login: pimeys
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I had to bump the nixpkgs input to unstable (it's on 20.09 in your flake??

How did you get 20.09 input in the flake? This one has been pointing to unstable for years:

https://git.sr.ht/~pimeys/nixos/tree/main/item/flake.nix#L7
