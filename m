From: "faukah" <faukah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nh: 4.1.0 -> 4.1.2
Date: Thu, 05 Jun 2025 05:35:41 +0000
Message-ID: <414046.c2942820548@nixpkgs.nixlore.dev>
In-Reply-To: <414046@nixpkgs.nixlore.dev>
References: <414046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414046#issuecomment-2942820548
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Oh wait
> 
> ```
> error: hash mismatch in fixed-output derivation '/nix/store/6r8gcimgx8vvnrhw5h0d94lpxiv4daj0-nh-4.1.1-vendor-staging.drv':
>          specified: sha256-/tbmzGUd1b4oa+29+eFdkE4l8vxMoIdHx40YgErY9pY=
>             got:    sha256-FCE50Ali6r6s8UE2m7uT6U+LQmMHztB/8OFwmbLNkvo=
> ```

My bad, I seem to have forgotten to update the `cargoHash`.
