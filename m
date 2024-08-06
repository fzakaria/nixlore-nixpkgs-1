From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxKernel.kernels.linux_zen: 6.10.1-zen1 -> 6.10.3-zen1 ; linuxKernel.kernels.linux_lqx: 6.9.11-lqx1 -> 6.10.3-lqx1
Date: Tue, 06 Aug 2024 13:53:39 +0000
Message-ID: <332700.c2271356164@nixpkgs.nixlore.dev>
In-Reply-To: <332700@nixpkgs.nixlore.dev>
References: <332700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332700#issuecomment-2271356164
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> CC @thiagokokada for review. Since I did this on my Mac, I don't know if the hash is correct. Please let me know if it isn't.

The hash seems to be incorrect, see Hydra logs:

```
error: hash mismatch in fixed-output derivation '/nix/store/8m0f1hn28an498kn7xpsv1ijbl5qkk0x-source.drv':
         specified: sha256-maEkQsBwm8WNb/rPpjNnUn1IdbsyML/YtPMoa0JA5ok=
            got:    sha256-Uh19IJq5mTR7gihcd9QMWyS/XOSyvdo9WfxWLikrOUM=
```
