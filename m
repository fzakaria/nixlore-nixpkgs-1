From: "haruki7049" <haruki7049@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jpm: Incorrect libpath and headerpath
Date: Sat, 23 May 2026 09:59:54 +0000
Message-ID: <373858.c4525005575@nixpkgs.nixlore.dev>
In-Reply-To: <373858@nixpkgs.nixlore.dev>
References: <373858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373858#issuecomment-4525005575
X-GitHub-Login: haruki7049
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi there. I still have this issue on `aarch64-darwin`. I think the change (https://github.com/NixOS/nixpkgs/pull/414808) doesn't resolve this issue.

```
[nix-shell:~/program-dir/hoge]$ jpm show-paths
tree:
binpath:    /nix/store/00dpkmjyxscv3q92s66ijw2if734h29n-jpm-1.1.0/bin
modpath:    /nix/store/00dpkmjyxscv3q92s66ijw2if734h29n-jpm-1.1.0/lib/janet
syspath:    /nix/store/00dpkmjyxscv3q92s66ijw2if734h29n-jpm-1.1.0/lib/janet
manpath:    /nix/store/00dpkmjyxscv3q92s66ijw2if734h29n-jpm-1.1.0/share/man/man1
libpath:    /nix/store/00dpkmjyxscv3q92s66ijw2if734h29n-jpm-1.1.0/lib
headerpath: /nix/store/00dpkmjyxscv3q92s66ijw2if734h29n-jpm-1.1.0/include/janet
buildpath:  build/
gitpath:    git
tarpath:    tar
curlpath:   curl

[nix-shell:~/program-dir/hoge]$
```

## System metadata

- system: `"aarch64-darwin"`
- host os: `Darwin 25.3.0, macOS 26.3.1`
- multi-user?: `yes`
- sandbox: `no`
- version: `nix-env (Nix) 2.31.2`
- channels(root): `"nixpkgs"`
- nixpkgs: `/nix/store/krhf9igjyi7h8c5mlddxd8fhwv1ljmzm-source`


Thank you.
