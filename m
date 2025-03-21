From: "gorfxx" <gorfxx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ncurses-6.5: Build failure - ERROR: noBrokenSymlinks
Date: Fri, 21 Mar 2025 18:28:16 +0000
Message-ID: <387912.c2744143393@nixpkgs.nixlore.dev>
In-Reply-To: <387912@nixpkgs.nixlore.dev>
References: <387912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/387912#issuecomment-2744143393
X-GitHub-Login: gorfxx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think im suffering the same issue. Im still new to nix so im not sure on the proper procedure to check that the change works. I cloned the repo and copied the change that you made onto it.  And tested the if it built by 

``export TEMPNIXPKGS=$HOME/repos/nixpkgs``
``nix-build $TEMPNIXPKGS -A ncurses`` (no error)
``nix-build $TEMPNIXPKGS -A libtinfo`` (no error)

I'm unfortunately too new to nix to add them to a shell.nix to see if a program still runs with them and cant move forward with the current versions on nixpkgs unstable.

Willing to run other tests if this isn't sufficient.

### System metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.19, NixOS, 25.05 (Warbler), 25.05.20250319.a84ebe2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/store/1728d3jg85mkz2w2cvk6vi74i30fn6x7-source`
```
