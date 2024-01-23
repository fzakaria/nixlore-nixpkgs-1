From: "raspher" <raspher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] peergos: init at 0.14.1
Date: Tue, 23 Jan 2024 17:10:15 +0000
Message-ID: <282470.c1906536214@nixpkgs.nixlore.dev>
In-Reply-To: <282470@nixpkgs.nixlore.dev>
References: <282470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282470#issuecomment-1906536214
X-GitHub-Login: raspher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```bash
$ ./result/bin/peergos 
Jan 23, 2024 5:59:00 PM peergos.server.util.Logging init
INFO: Logging to /home/raspher/.peergos/peergos.0.log
Run with -help to show options
```
On local build using `nix-shell -p` and `nix-build -E 'with import <nixpkgs> {}; callPackage ./package.nix {}' -v` it was fine. Maybe it's related to generating .so files (comments in `package.nix` may explain). I previously had generated those files by just running binary which wants to log to `~/.peergos/...`

Can you retry build and run this?
