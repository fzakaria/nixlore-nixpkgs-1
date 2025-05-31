From: "pineapplehunter" <pineapplehunter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitify: 6.3.0 -> 6.4.1
Date: Sat, 31 May 2025 19:00:20 +0000
Message-ID: <412727.c2925589863@nixpkgs.nixlore.dev>
In-Reply-To: <412727@nixpkgs.nixlore.dev>
References: <412727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412727#issuecomment-2925589863
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am having some issues building the update on my machine with a hash mismatch. I will take a look into what is causing the issue.

error log
```
...
 error: hash mismatch in fixed-output derivation '/nix/store/8k22hdm6a1k8cibf7zarpc7sk2fxqr39-gitify-pnpm-deps.drv':
         specified: sha256-4Ite75ZMMSbPnmNcpoYaggiH9r2xQYkOnl29CF/6swA=
            got:    sha256-J2h0LGd7uZJ0uQy3lq47geU+VPK8zILJKRFFRMuGS1g=
error: Cannot build '/nix/store/8ky9avhnip47szra948xk91j4ingrc7k-gitify-6.4.1.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/7v6flkaw7f9rzn3blclf5g93z7cb979v-gitify-6.4.1
error: Cannot build '/nix/store/yd5dzd6gc3c60z0s8b39g4zd7pxwf2l7-review-shell.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/5lh3hxapdaiw8x6lddvw1f2awqvpc7q3-review-shell
1 package failed to build:
gitify
```
## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 412727`
Commit: `a4474627282726e5278cbf4e9792c7b9fd38d95a`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- gitify

---
### `aarch64-linux`

  :x: 1 package failed to build:

- gitify

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- gitify

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- gitify
