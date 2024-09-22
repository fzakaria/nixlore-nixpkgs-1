From: "Duckle29" <Duckle29@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] thelounge: 4.4.1 -> 4.4.3
Date: Sun, 22 Sep 2024 22:24:02 +0000
Message-ID: <343550.c2366991328@nixpkgs.nixlore.dev>
In-Reply-To: <343550@nixpkgs.nixlore.dev>
References: <343550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343550#issuecomment-2366991328
X-GitHub-Login: Duckle29
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hash mismatch.
> 
> ```
> unpacking source archive /build/v4.4.3.tar.gz
> error: hash mismatch in fixed-output derivation '/nix/store/igz2hq97gdhijns4xgncg7np4mbkhn2a-source.drv':
>          specified: sha256-csVrgsEy9HjSBXxtgNG0hcBrR9COlcadhMQrw6BWPc4=
>             got:    sha256-lDbyqVFjhF2etRx31ax7KiQ1QKgVhD8xkTog/E3pUlA=
> ```

Huh, somehow I copied the yarn cache twice. Thanks.
Should be fixed now.
`nixpkgs-review pr 343550` runs successfully too
