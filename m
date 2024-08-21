From: "martiege" <martiege@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] taskchampion-sync-server 0.4.1-unstable-2024-04-08 -> 0.4.1-unstable-2024-08-20
Date: Wed, 21 Aug 2024 11:28:08 +0000
Message-ID: <336279.c2301821974@nixpkgs.nixlore.dev>
In-Reply-To: <336279@nixpkgs.nixlore.dev>
References: <336279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336279#issuecomment-2301821974
X-GitHub-Login: martiege
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am getting a hash mismatch for the cargo deps, NixOS x86_64-linux
> 
> ```
> error: hash mismatch in fixed-output derivation '/nix/store/3ycpjahifchbw9hvhhmyq23dylrscywh-taskchampion-sync-server-0.4.1-unstable-2024-08-20-vendor.tar.gz.drv':
>          specified: sha256-11aBLUIq5bDCJWgxsm2iMMMaPR6yHEzozgae5f/swnc=
>             got:    sha256-/HfkE+R8JoNGkCCNQpE/JjGSqPHvjCPnTjOFPCFfJ7A=
> ```

Oops, I think I created my initial branch without reference to upstream/master or something, I've updated it now and it seems to work
