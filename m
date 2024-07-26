From: "xanderio" <xanderio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nushell: 0.95.0 -> 0.96.0
Date: Fri, 26 Jul 2024 11:19:58 +0000
Message-ID: <329681.c2252547480@nixpkgs.nixlore.dev>
In-Reply-To: <329681@nixpkgs.nixlore.dev>
References: <329681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329681#issuecomment-2252547480
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nushell_plugin_query-0.96.0:
```
┃        > error: linking with `/nix/store/k8mrxviw965lv59hqbln3297jwfffm2w-clang-wrapper-16.0.6/bin/cc` failed: exit status: 1
┃        >   |
┃        >   = note: env -u IPHONEOS_DEPLOYMENT_TARGET -u TVOS_DEPLOYMENT_TARGET LC_ALL="C" PATH="/nix/store/8wjjv08wbm62l74xbn6nh3w48xv44hfl-rustc-1.78.0/lib/rustlib/aarch64-appl…
┃        >   = note: ld: library not found for -lcurl
┃        >           clang-16: error: linker command failed with exit code 1 (use -v to see invocation)
┃        >
┃        >
┃        > error: could not compile `nu_plugin_query` (bin "nu_plugin_query") due to 1 previous error
```

For nushell itself there are multiple test failures.
```
test result: FAILED. 1209 passed; 101 failed; 24 ignored; 0 measured; 4 filtered out; finished in 241.09s
```
