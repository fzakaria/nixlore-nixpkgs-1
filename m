From: "mattiasflodin" <mattiasflodin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vivaldi crashes on specific web pages
Date: Sun, 28 Apr 2024 12:09:19 +0000
Message-ID: <307424.c2081462462@nixpkgs.nixlore.dev>
In-Reply-To: <307424@nixpkgs.nixlore.dev>
References: <307424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/307424#issuecomment-2081462462
X-GitHub-Login: mattiasflodin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Everything working fine on nixos-unstable (`Vivaldi 6.6.3271.57 stable`).

I can't even start Vivaldi if I install it from unstable.
```
% vivaldi --version
readlink: symbol lookup error: /nix/store/35pq4hr29c3sl79lgfwgsvd9nwzyp4am-glibc-2.39-5/lib/libc.so.6: undefined symbol: __tunable_is_initialized, version GLIBC_PRIVATE
dirname: symbol lookup error: /nix/store/35pq4hr29c3sl79lgfwgsvd9nwzyp4am-glibc-2.39-5/lib/libc.so.6: undefined symbol: __tunable_is_initialized, version GLIBC_PRIVATE
'Proprietary media' support is not installed. Attempting to fix this for the next restart.
cat: symbol lookup error: /nix/store/35pq4hr29c3sl79lgfwgsvd9nwzyp4am-glibc-2.39-5/lib/libc.so.6: undefined symbol: __tunable_is_initialized, version GLIBC_PRIVATE
cat: symbol lookup error: /nix/store/35pq4hr29c3sl79lgfwgsvd9nwzyp4am-glibc-2.39-5/lib/libc.so.6: undefined symbol: __tunable_is_initialized, version GLIBC_PRIVATE
%
```
