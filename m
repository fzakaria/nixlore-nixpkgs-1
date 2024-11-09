From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] etherpad-lite: init at 2.2.6
Date: Sat, 09 Nov 2024 20:39:40 +0000
Message-ID: <353814.c2466453290@nixpkgs.nixlore.dev>
In-Reply-To: <353814@nixpkgs.nixlore.dev>
References: <353814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353814#issuecomment-2466453290
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the package builds fine.

i seem to also get a run-time error tho about the db, for which it similarly defaults to trying to write to the nix store:

```
[2024-11-09T21:34:13.932] [ERROR] server - Error: ENOENT: no such file or directory, open '/nix/store/b5yhggnm80kp5ifkdyr0chqbdw30r7l5-etherpad-lite-2.2.6/lib/var/dirty.db'
```

could you maybe update your instructions to incorporate that one as well?

(i kinda wish it at least had a working `--help` to kinda clarify stuff like this...)
