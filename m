From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] devdash: init at 0.5.0
Date: Sat, 21 Oct 2023 00:41:45 +0000
Message-ID: <262336.c1773562174@nixpkgs.nixlore.dev>
In-Reply-To: <262336@nixpkgs.nixlore.dev>
References: <262336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262336#issuecomment-1773562174
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried an example config, and it can't open `/bin/cat`

![image](https://github.com/NixOS/nixpkgs/assets/140964/e9f6e674-f845-40f9-8ce7-6491129416a6)

edit: seems to be hardcoded?
```shell
$ fd -L . results/ --type x -x strings | grep .........bin/cat -o
cstatus=/bin/cat
evel] = /bin/cat
aldomain/bin/cat
/loadavg/bin/cat
/meminfo/bin/cat
_]+)\}?)/bin/cat
```
