From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtool: 2.4.7 -> 2.5.4
Date: Wed, 01 Jan 2025 15:31:05 +0000
Message-ID: <363684.c2567051708@nixpkgs.nixlore.dev>
In-Reply-To: <363684@nixpkgs.nixlore.dev>
References: <363684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363684#issuecomment-2567051708
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm seeing a hash mismatch on staging for libtool on x86_64-linux right now.
> 
> ```
> error: hash mismatch in fixed-output derivation '/nix/store/izbfj3rckm6lyip0y99dw9hyyap52kg6-libtool-2.5.4.tar.gz.drv':
>         likely URL: https://ftpmirror.gnu.org/libtool/libtool-2.5.4.tar.gz
>          specified: sha256-2o67LOTc9GuQCY2vliz/po9LT2LqYPeY0O8Skp7eat8=
>             got:    sha256-DFroQ6osZmBT/jtl6vdid+Pae3Fz3zCouS8N8e239DY=
> ```

I get the same hash mismatch.
