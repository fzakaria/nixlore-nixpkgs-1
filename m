From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] phpdocumentor: switch to buildComposerProject2
Date: Sat, 11 Jan 2025 17:12:39 +0000
Message-ID: <372759.c2585345352@nixpkgs.nixlore.dev>
In-Reply-To: <372759@nixpkgs.nixlore.dev>
References: <372759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372759#issuecomment-2585345352
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got this on my side:

```
error: hash mismatch in fixed-output derivation '/nix/store/bibrzzvvpml16igzlf1rb5i9qvjkxw9b-phpdocumentor-composer-repository-3.6.0.drv':
         specified: sha256-Q1y18ERUs4iRd94JqBYVRNizR3v5MBTtItsxvGkrkyU=
            got:    sha256-PVaa0o8daoqXs8l3bF/Fsmtx3bdpO2uXTnR4tx8cUC4=
error: 1 dependencies of derivation '/nix/store/7phaf2iazqqj968gc9qgngvwnkbx5zza-phpdocumentor-3.6.0.drv' failed to build
```
