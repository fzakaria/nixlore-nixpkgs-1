From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gradle: 8.12.1 -> 8.13
Date: Sat, 08 Mar 2025 12:17:08 +0000
Message-ID: <388163.c2708238054@nixpkgs.nixlore.dev>
In-Reply-To: <388163@nixpkgs.nixlore.dev>
References: <388163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388163#issuecomment-2708238054
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixpkgs-review, x64 Linux

```
1 package marked as broken and skipped:
jextract

1 package failed to build:
pidginPackages.purple-signald

71 packages built:
-snip-
```

```
       > signald_procmgmt.c: In function 'signald_kill_process':
       > signald_procmgmt.c:30:5: error: implicit declaration of function 'kill' []
       >    30 |     kill(pid, SIGTERM);
       >       |     ^~~~
       > make: *** [Makefile:45: signald_procmgmt.o] Error 1
```
