From: "alunduil" <alunduil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixos 24.11: services.zfs.autoReplication broken due to incompatible zfs-replicate
Date: Fri, 27 Dec 2024 12:46:44 +0000
Message-ID: <368276.c2563670010@nixpkgs.nixlore.dev>
In-Reply-To: <368276@nixpkgs.nixlore.dev>
References: <368276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368276#issuecomment-2563670010
X-GitHub-Login: alunduil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Two options for this:
1. Use an old version of zfs-replicate
2. Update the dependency from lz4 to lz4c

I don't run nix any longer so would appreciate someone else applying the fix and taking maintainership.
