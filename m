From: "uzytkownik" <uzytkownik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firejail --appimage tries to execute /bin/bash
Date: Sun, 10 Mar 2024 00:16:51 +0000
Message-ID: <293090.c1987020708@nixpkgs.nixlore.dev>
In-Reply-To: <293090@nixpkgs.nixlore.dev>
References: <293090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293090#issuecomment-1987020708
X-GitHub-Login: uzytkownik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On another app it seems that it picks the wrong environment?

```
Reading profile /nix/store/1nljmpphdbv0w7gbj4c5ipqbm5g9b6nb-firejail-0.9.72/etc/firejail/default.profile
Reading profile /nix/store/1nljmpphdbv0w7gbj4c5ipqbm5g9b6nb-firejail-0.9.72/etc/firejail/default.local
Reading profile /nix/store/1nljmpphdbv0w7gbj4c5ipqbm5g9b6nb-firejail-0.9.72/etc/firejail/globals.local
Reading profile /nix/store/1nljmpphdbv0w7gbj4c5ipqbm5g9b6nb-firejail-0.9.72/etc/firejail/disable-common.inc
Reading profile /nix/store/1nljmpphdbv0w7gbj4c5ipqbm5g9b6nb-firejail-0.9.72/etc/firejail/disable-common.local
Reading profile /nix/store/1nljmpphdbv0w7gbj4c5ipqbm5g9b6nb-firejail-0.9.72/etc/firejail/disable-programs.inc
Reading profile /nix/store/1nljmpphdbv0w7gbj4c5ipqbm5g9b6nb-firejail-0.9.72/etc/firejail/disable-programs.local

** Note: you can use --noprofile to disable default.profile **

Parent pid 292046, child pid 292047
Error: dumpable process
Remove read permission on fseccomp executable

** Warning: dropping all Linux capabilities and setting NO_NEW_PRIVS prctl **

Mounting appimage type 2
Error: dumpable process
Remove read permission on fseccomp executable
Error: dumpable process
Remove read permission on fseccomp executable
Child process initialized in 120.51 ms
Could not start dynamically linked executable: /run/firejail/appimage/AppRun.wrapped
NixOS cannot run dynamically linked executables intended for generic
linux environments out of the box. For more information, see:
https://nix.dev/permalink/stub-ld

Parent is shutting down, bye...
AppImage detached
```
