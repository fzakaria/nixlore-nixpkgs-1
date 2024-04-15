From: "pbek" <pbek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] handheld-daemon: 1.1.0 -> 2.6.4
Date: Mon, 15 Apr 2024 18:19:05 +0000
Message-ID: <303846.c2057535849@nixpkgs.nixlore.dev>
In-Reply-To: <303846@nixpkgs.nixlore.dev>
References: <303846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303846#issuecomment-2057535849
X-GitHub-Login: pbek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Have you set controller emulation to dualsense in hhd.dev?

I have

> ROG Ally also uses the hrtrigger, and there will be appropriate logs showing if it works

I can't see any of those logs with ` sudo journalctl -b -e`.

I can only see lots of those:

```
Apr 15 20:17:16 ally2 hhd[12787]: /nix/store/5gldb5b71w2qk073xcvkpbzliwdwv29p-set-environment: line 15: warning: setlocale: LC_COLLATE: cannot change locale (de_AT.UTF-8): No such file or directory
Apr 15 20:17:16 ally2 hhd[12787]: /nix/store/5gldb5b71w2qk073xcvkpbzliwdwv29p-set-environment: line 16: warning: setlocale: LC_CTYPE: cannot change locale (en_US.UTF-8): No such file or directory
Apr 15 20:17:16 ally2 hhd[12787]: /nix/store/5gldb5b71w2qk073xcvkpbzliwdwv29p-set-environment: line 21: warning: setlocale: LC_NUMERIC: cannot change locale (de_AT.UTF-8): No such file or directory
Apr 15 20:17:16 ally2 hhd[12787]: /nix/store/5gldb5b71w2qk073xcvkpbzliwdwv29p-set-environment: line 24: warning: setlocale: LC_TIME: cannot change locale (de_AT.UTF-8): No such file or directory
Apr 15 20:17:18 ally2 hhd[12794]: /nix/store/5gldb5b71w2qk073xcvkpbzliwdwv29p-set-environment: line 15: warning: setlocale: LC_COLLATE: cannot change locale (de_AT.UTF-8): No such file or directory
Apr 15 20:17:18 ally2 hhd[12794]: /nix/store/5gldb5b71w2qk073xcvkpbzliwdwv29p-set-environment: line 16: warning: setlocale: LC_CTYPE: cannot change locale (en_US.UTF-8): No such file or directory
```
