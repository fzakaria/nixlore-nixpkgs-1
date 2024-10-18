From: "jackwilsdon" <jackwilsdon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: bitwarden-desktop
Date: Fri, 18 Oct 2024 09:34:01 +0000
Message-ID: <349491.c2421972511@nixpkgs.nixlore.dev>
In-Reply-To: <349491@nixpkgs.nixlore.dev>
References: <349491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349491#issuecomment-2421972511
X-GitHub-Login: jackwilsdon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't seem to reproduce this on master or 27e30d1 (from your `nix-info`):

```text
Running phase: checkPhase
~/source/apps/desktop/desktop_native ~/source
Executing cargoCheckHook
+ cargo test -j 2 --profile release --target x86_64-unknown-linux-gnu --offline -- --test-threads=2 --skip=password::password::tests::test
warning: `/build/.cargo/config` is deprecated in favor of `config.toml`
note: if you need to support cargo 1.38 or earlier, you can symlink `config` to `config.toml`
   Compiling proc-macro2 v1.0.86
   Compiling unicode-ident v1.0.12
   Compiling serde v1.0.209
   Compiling quote v1.0.37
   Compiling syn v2.0.77
   Compiling equivalent v1.0.1
   Compiling libc v0.2.155
   Compiling hashbrown v0.14.5
   Compiling indexmap v2.5.0
   Compiling toml_datetime v0.6.8
   Compiling serde_spanned v0.6.7
   Compiling cfg-if v1.0.0
   Compiling winnow v0.6.18
   ... continues and build completes ...
```
