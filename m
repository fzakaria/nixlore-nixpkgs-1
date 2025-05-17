From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signald: set jdkOnBuild
Date: Sat, 17 May 2025 11:53:39 +0000
Message-ID: <407902.c2888337568@nixpkgs.nixlore.dev>
In-Reply-To: <407902@nixpkgs.nixlore.dev>
References: <407902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407902#issuecomment-2888337568
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pidginPackages.purple-signald` on Linux fails with:

```
signald_procmgmt.c: In function 'signald_kill_process':
signald_procmgmt.c:30:5: error: implicit declaration of function 'kill' [-Wimplicit-function-declaration]
   30 |     kill(pid, SIGTERM);
      |     ^~~~
make: *** [Makefile:45: signald_procmgmt.o] Error 1
```
