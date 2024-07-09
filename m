From: "YvanDaSilva" <YvanDaSilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kcl: 0.8.9 -> 0.9.0
Date: Tue, 09 Jul 2024 07:14:53 +0000
Message-ID: <324842.c2216784532@nixpkgs.nixlore.dev>
In-Reply-To: <324842@nixpkgs.nixlore.dev>
References: <324842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324842#issuecomment-2216784532
X-GitHub-Login: YvanDaSilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello @selfuryon 

FYI: this will not build for darwin arch.
I was also creating a patch for nixpkgs: https://github.com/NixOS/nixpkgs/compare/master...YvanDaSilva:nixpkgs:kcl-update

but now I'm stuck on :
```
'/private/tmp/nix-build-kclvm_cli-0.9.0.drv-0/source/cli/target/aarch64-apple-darwin/release/libkclvm_cli_cdylib.dylib' (no such file), '/nix/store/dq1ghaifl9rs3hz3j6v7glgkvjs404qw-rustc-1.78.0/lib/rustlib/aarch64-apple-darwin/lib/libkclvm_cli_cdylib.dylib' (no such file), '/homeless-shelter/lib/libkclvm_cli_cdylib.dylib' (no such file), '/usr/local/lib/libkclvm_cli_cdylib.dylib' (no such file), '/usr/lib/libkclvm_cli_cdylib.dylib' (no such file, not in dyld cache)
error: test failed, to rerun pass `--bin kclvm_cli`
```
You can see more on the slack kcl release thread https://cloud-native.slack.com/archives/C05TC96NWN8/p1720185862841689
