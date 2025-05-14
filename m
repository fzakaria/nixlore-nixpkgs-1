From: "MisileLab" <MisileLab@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iana-etc: 20250108 -> 20250505
Date: Wed, 14 May 2025 18:14:01 +0000
Message-ID: <406524.c2881117611@nixpkgs.nixlore.dev>
In-Reply-To: <406524@nixpkgs.nixlore.dev>
References: <406524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406524#issuecomment-2881117611
X-GitHub-Login: MisileLab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Seems to fail the hash check in `staging`:
> 
> ```
> $ nix build --no-link github:NixOS/nixpkgs/staging#iana-etc
> error: hash mismatch in fixed-output derivation '/nix/store/i1i9gb7cprgxy0rd7x0wr7cwg2v4aly5-source.drv':
>          specified: sha256-hsmXaMilyDG+JlDvvT8qfgcgk4dVBLil8j4cJzxdkak=
>             got:    sha256-p+VTQMtuhMu64bPK86dRMA7qpk8PtlgI+/vAuiyljXw=
> error: 1 dependencies of derivation '/nix/store/778081bbjkbkcsik8gz3k8wzvw0rx2b9-iana-etc-20250505.drv' failed to build
> ```

Can you make fix hash pr? I don't have time now.
