From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eztrace: 1.1-11 -> 2.1.1
Date: Sun, 06 Apr 2025 22:10:48 +0000
Message-ID: <395939.c2781696665@nixpkgs.nixlore.dev>
In-Reply-To: <395939@nixpkgs.nixlore.dev>
References: <395939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395939#issuecomment-2781696665
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>```
> Undefined symbols for architecture arm64:
>   "___cyg_profile_func_enter", referenced from:
>       _baz in foo.c.o
>       _foo in foo.c.o
>       _bar in foo.c.o
>       _main in foo.c.o
>   "___cyg_profile_func_exit", referenced from:
>       _baz in foo.c.o
>       _foo in foo.c.o
>       _foo in foo.c.o
>       _bar in foo.c.o
>       _main in foo.c.o
> ld: symbol(s) not found for architecture arm64
> clang: error: linker command failed with exit code 1 (use -v to see invocation)
>```

Not sure why this is happening on darwin (both arm and x86_64). Does anyone have any ideas?
