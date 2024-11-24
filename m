From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rerun: 0.18.2 -> 0.20.2
Date: Sun, 24 Nov 2024 16:20:24 +0000
Message-ID: <358093.c2496093294@nixpkgs.nixlore.dev>
In-Reply-To: <358093@nixpkgs.nixlore.dev>
References: <358093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358093#issuecomment-2496093294
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the delay, I was referring to the [ofborg report for x86_64-darwin](https://github.com/NixOS/nixpkgs/pull/358093/checks?check_run_id=33413982011):

```
patching script interpreter paths in /nix/store/rkxf1c04ns24kilnrm6hv3i9c7wdblzf-rerun-0.20.1-vendor.tar.gz
error: hash mismatch in fixed-output derivation '/nix/store/p7j2c37qa6mf6lppgqj7x6irxp9v4xnz-rerun-0.20.1-vendor.tar.gz.drv':
         specified: sha256-APo3AjKM3n/lS5QZg0VEW83RAZIm6T5/itADPQ4qSNs=
            got:    sha256-CIPjJSoHUAF8tCU4NNclsIViu9hWwmsVYpjvySRqqfc=
```

> I did build this package on both x86_64-linux and aarch64-darwin with the same deps hash, so I don't understand your point.

H'm, should we tell ofborg to give it another try

---

P.S. The non-python app runs fine on x86_64-linux with wayland
