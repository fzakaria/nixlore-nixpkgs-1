From: "srd424" <srd424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "this system does not support the kernel namespaces that are required for sandboxing" when running in nspawn
Date: Wed, 07 May 2025 19:34:24 +0000
Message-ID: <405256.c2863185458@nixpkgs.nixlore.dev>
In-Reply-To: <405256@nixpkgs.nixlore.dev>
References: <405256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/405256#issuecomment-2863185458
X-GitHub-Login: srd424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the delay, I had a storage pool explode in a bizarre and horrifying manner ..

Anyway, disabling the check just means it explodes a bit later when it tries to set-up the build environment:
```
this derivation will be built:
  /nix/store/crhhrsnqzdz9wh7xfv6r55lni8a4i3b0-nix-shell.drv
error:
       … while setting up the build environment

       error: mounting /proc: Operation not permitted
```
