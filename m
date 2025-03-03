From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] grocy: 4.3.0 -> 4.4.2
Date: Mon, 03 Mar 2025 03:11:26 +0000
Message-ID: <386436.c2693176756@nixpkgs.nixlore.dev>
In-Reply-To: <386436@nixpkgs.nixlore.dev>
References: <386436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386436#issuecomment-2693176756
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@erplsf I'm getting the following hash mismatch when trying to run the 4.4.2 service.
```
warning: Git tree '/home/tebriel/work/src/forge.frodux.in/Frodux/nixos' is dirty
error: hash mismatch in fixed-output derivation '/nix/store/3yvrcibi4qpln3wvlrihg6xwri280ypd-grocy-composer-vendor-4.4.2.drv':
        likely URL: (unknown)
         specified: sha256-DxxFL0eRI3dyanVDF1ULCP01qWXOBIBGZd1gPO8Gvak=
            got:    sha256-cKKJFsDoQqiW7qicZi2sZ6Fmymg/4oU45PWJ0NsjjtY=
```
