From: "MisileLab" <MisileLab@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: edgedb
Date: Wed, 02 Oct 2024 00:32:27 +0000
Message-ID: <345806.c2387318111@nixpkgs.nixlore.dev>
In-Reply-To: <345806@nixpkgs.nixlore.dev>
References: <345806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345806#issuecomment-2387318111
X-GitHub-Login: MisileLab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @MisileLab greetings edgedb builds on master
> 
> ```
> nix build github:nixos/nixpkgs/8b832758af5773048aae830eb55cb11bb572266c#edgedb
> ```
> 
> ```
> nix-info -m
>  - system: `"x86_64-linux"`
>  - host os: `Linux 6.10.12, NixOS, 24.11 (Vicuna), 24.11.20240930.5aa3097`
>  - multi-user?: `yes`
>  - sandbox: `yes`
>  - version: `nix-env (Nix) 2.18.8`
>  - nixpkgs: `/nix/store/f5qdxpiws5wkv3mirk6ii9rs48csc6nk-source`
> ```

hmm, i can't build with that nixpkgs (strange and also edgedb's nix store is same)

i think this is real problem
```
thread 'main' panicked at cargo-auditable/src/rustc_wrapper.rs:101:39:
called `Option::unwrap()` on a `None` value
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
```
