From: "meetmangukiya" <meetmangukiya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: libiconv-darwin (static)
Date: Mon, 08 Jul 2024 09:56:01 +0000
Message-ID: <320448.c2213569580@nixpkgs.nixlore.dev>
In-Reply-To: <320448@nixpkgs.nixlore.dev>
References: <320448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/320448#issuecomment-2213569580
X-GitHub-Login: meetmangukiya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i tried staging-next, it seems to fail in `installCheckPhase` with a bunch of failing tests. also looks like staging-next is already in master. the command i tried `nix-shell -p pkgsStatic.libiconv --pure -I nixpkgs=https://github.com/nixos/nixpkgs/archive/master.tar.gz`

```
Ok:                 2   
Expected Fail:      0   
Fail:               33  
Unexpected Pass:    0   
Skipped:            0   
Timeout:            0   
```
