From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pypy derivations produce broken python installation for x86_64-linux
Date: Sun, 14 Jan 2024 04:07:00 +0000
Message-ID: <280855.c1890840646@nixpkgs.nixlore.dev>
In-Reply-To: <280855@nixpkgs.nixlore.dev>
References: <280855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280855#issuecomment-1890840646
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hi, I cant reproduce the issue on nixos

```
 git checkout 2284e61bd9df081fb2d4cc162b1d6b3d9752b02d
 nix-build -A pypy310
./result/bin/pypy3 -m sysconfig

Platform: "linux-x86_64"
Python version: "3.10"
Current installation scheme: "posix_prefix"

Paths: 
	data = "/home/kirillvr/nixpkgs/result/pypy3.10-c"
	include = "/home/kirillvr/nixpkgs/result/pypy3.10-c/include/pypy3.10"
	platinclude = "/home/kirillvr/nixpkgs/result/pypy3.10-c/include/pypy3.10"
	platlib = "/home/kirillvr/nixpkgs/result/pypy3.10-c/lib/pypy3.10/site-packages"
	platstdlib = "/home/kirillvr/nixpkgs/result/pypy3.10-c/lib/pypy3.10"
	purelib = "/home/kirillvr/nixpkgs/result/pypy3.10-c/lib/pypy3.10/site-packages"
	scripts = "/home/kirillvr/nixpkgs/result/pypy3.10-c/bin"
	stdlib = "/home/kirillvr/nixpkgs/result/pypy3.10-c/lib/pypy3.10"
```
