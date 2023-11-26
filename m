From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/snapraid: remove from top-level
Date: Sun, 26 Nov 2023 23:41:41 +0000
Message-ID: <270084.c1826940813@nixpkgs.nixlore.dev>
In-Reply-To: <270084@nixpkgs.nixlore.dev>
References: <270084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270084#issuecomment-1826940813
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am not sure hardware is the right place as it does not install any drivers. iirc I put it in tasks as it's the same place as `swraid.nix`, which is probably the closest tool in nixpkgs. Maybe under `services` is best?

i am also in favour of `software` as essentially snapraid is a daemon which periodically creates parity files of a set of folders. Maybe `borgbackup` (also under `software`) is a better comparison?
