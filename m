From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: cargo-expand (aarch64-darwin)
Date: Fri, 17 Jan 2025 15:25:20 +0000
Message-ID: <374458.c2598605614@nixpkgs.nixlore.dev>
In-Reply-To: <374458@nixpkgs.nixlore.dev>
References: <374458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/374458#issuecomment-2598605614
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Odd, it looks like that directory actually is missing, though its siblings are present:

```
$ ls ../cargo-expand-1.0.100-vendor.tar.gz/bat/src/syntax_mapping/builtins/
README.md  bsd-family  common  linux  unix-family
```

Is this maybe because it is an empty directory (other than its `.gitkeep`)? https://github.com/sharkdp/bat/tree/33aabc696a5c958f1f7c655c9464ae13dfc5c24a/src/syntax_mapping/builtins/macos
