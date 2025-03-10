From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] imv: add patch for libnsgif
Date: Mon, 10 Mar 2025 06:24:00 +0000
Message-ID: <388255.c2709552861@nixpkgs.nixlore.dev>
In-Reply-To: <388255@nixpkgs.nixlore.dev>
References: <388255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388255#issuecomment-2709552861
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like the url is not stable:
```
error: hash mismatch in fixed-output derivation '/nix/store/abkz6b6a17ww1kqxc8vcnapw9j56ycs7-update-libnsgif-backend.drv':
         specified: sha256-bbGtnHb0ab5bRB4gDqTyMcDLOgCCpXsIVVPIQdsd1ag=
            got:    sha256-/OQeDfIkPtJIIZwL8jYVRy0B7LSBi9/NvAdPoDm851k=
```
I'm not familiar with sourcehut, is there a way to get a stable reference to a patch? If not, copy it into Nixpkgs.
