From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pymc: 5.17.0 -> 5.18.0
Date: Sat, 09 Nov 2024 17:52:34 +0000
Message-ID: <353615.c2466323199@nixpkgs.nixlore.dev>
In-Reply-To: <353615@nixpkgs.nixlore.dev>
References: <353615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353615#issuecomment-2466323199
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting a hash mismatch for this:

```
error: hash mismatch in fixed-output derivation '/nix/store/023wp6pkb98izicxxsj4ahia2q95979d-source.drv':
        likely URL: https://github.com/pymc-devs/pymc/archive/refs/tags/v5.18.0.tar.gz
         specified: sha256-XJWAzJ8B5MZlMA6gF8OAUeXUHfPH2/buvoGlthgc+Qw=
            got:    sha256-rH6sh05rSrhakcfdc+BSR37kQYO/QEPuw8hHMZZGwdE=
error: 1 dependencies of derivation '/nix/store/x4v0is9d3r21p0hahh08jv2w8szbbfmf-python3.11-pymc-5.18.0.drv' failed to build
```

Would you look into that?
