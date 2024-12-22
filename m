From: "zvictor" <zvictor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: windsurf
Date: Sun, 22 Dec 2024 20:44:47 +0000
Message-ID: <356478.c2558593252@nixpkgs.nixlore.dev>
In-Reply-To: <356478@nixpkgs.nixlore.dev>
References: <356478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356478#issuecomment-2558593252
X-GitHub-Login: zvictor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the workaround suggested by @KenMacD works for me, but does not allow me to have windsurf AND vscode installed at the same time. I have to pick one, otherwise I get this:

```
 > error: collision between `/nix/store/8knxzfhsqj3pddhscq2k14nc1gq0ba33-vscode-1.96.0/lib/vscode/icudtl.dat' and `/nix/store/19k4qjs653h05fx7pwrrics57ri3ggyh-windsurf-1.1.1/lib/vscode/icudtl.dat'
```
