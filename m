From: "repparw" <repparw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] opencode: 0.0.52 -> 0.1.194
Date: Sun, 29 Jun 2025 15:45:56 +0000
Message-ID: <419604.c3016803368@nixpkgs.nixlore.dev>
In-Reply-To: <419604@nixpkgs.nixlore.dev>
References: <419604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419604#issuecomment-3016803368
X-GitHub-Login: repparw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
error: hash mismatch in fixed-output derivation '/nix/store/1wz3fhhx76891alvvhkjpwbpyszxq2zx-opencode-0.1.162-node-modules.drv':
         specified: sha256-WiOFWCpB9aQ4TvvOSoaVHzt6KBbEjQMjDs2LDm38/B4=
            got:    sha256-DQ259QnYp04xbnopqoXUh4b0JVXoJEUvfYIC084oH0M=
error: 1 dependencies of derivation '/nix/store/mbfjc7zp4vmw12xn6p2clc0jm4x21gps-opencode-0.1.162.drv' failed to build
error: 1 dependencies of derivation '/nix/store/1ghcywz6f6bv2zymz78dk1wjal85f92v-review-shell.drv' failed to build
```

I'm getting this, not sure why? Does it work on your side?
