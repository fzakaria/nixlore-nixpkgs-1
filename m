From: "abhisheksingh0x558" <abhisheksingh0x558@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fnlfmt: 0.3.1 -> 0.3.2
Date: Sun, 20 Oct 2024 17:24:08 +0000
Message-ID: <349207.c2425138153@nixpkgs.nixlore.dev>
In-Reply-To: <349207@nixpkgs.nixlore.dev>
References: <349207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349207#issuecomment-2425138153
X-GitHub-Login: abhisheksingh0x558
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Fails with:
>
> ```
> ┃        > Running phase: buildPhase
> ┃        > /nix/store/jsnhczy4jwn4d3pkimy95kk3m8alyy4w-lua-5.2.4/bin/lua: ...l-1.5.1-1/fennel-1.5.1-1-rocks/fennel/1.5.1-1/bin/fennel:7172: cli.fnl: No such file or directory
> ┃        > stack traceback:
> ┃        >      [C]: in function 'assert'
> ┃        >      ...l-1.5.1-1/fennel-1.5.1-1-rocks/fennel/1.5.1-1/bin/fennel:7172: in function <...l-1.5.1-1/fennel-1.5.1-1-rocks/fennel/1.5.1-1/bin/fennel:7165>
> ┃        >      (...tail calls...)
> ┃        >      [C]: in ?
> ```
Checking
