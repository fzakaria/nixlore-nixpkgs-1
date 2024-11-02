From: "sbhal" <sbhal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ocaml fails to build on hydra aarch64-darwin
Date: Sat, 02 Nov 2024 18:07:30 +0000
Message-ID: <350394.c2453066235@nixpkgs.nixlore.dev>
In-Reply-To: <350394@nixpkgs.nixlore.dev>
References: <350394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350394#issuecomment-2453066235
X-GitHub-Login: sbhal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having same issue
```
nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.6.0, macOS 14.7`
 - multi-user?: `yes`
 - sandbox: `relaxed`
 - version: `nix-env (Nix) 2.18.8`
 - nixpkgs: `/nix/store/r2hk87rfvc5fpfbl2bj64a3x7mcq9f6c-source`
```

```
building the system configuration...
error: builder for '/nix/store/0r78nqfmxpd7xm0c6wj07iva6v0xsfb3-nix.conf.drv' failed with exit code 1
error: 1 dependencies of derivation '/nix/store/jx269gjzw9s9lx07bxz9ixb1agqm8i2c-etc.drv' failed to build
error (ignored): error: cannot unlink '/private/tmp/nix-build-ocaml-5.2.0.drv-2/ocaml-5.2.0': Directory not empty
error: 1 dependencies of derivation '/nix/store/rxc0gczyq01265rh9nmvhiays9lzjq6l-darwin-system-24.11.20241029.807e915+darwin4.e56d80b.drv' failed to build
```
