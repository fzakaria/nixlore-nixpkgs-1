From: "toast003" <toast003@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] handheld-daemon: 1.1.0 -> 2.6.4
Date: Mon, 15 Apr 2024 18:21:46 +0000
Message-ID: <303846.c2057540272@nixpkgs.nixlore.dev>
In-Reply-To: <303846@nixpkgs.nixlore.dev>
References: <303846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303846#issuecomment-2057540272
X-GitHub-Login: toast003
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> I can only see lots of those:
> 
> ```
> Apr 15 20:17:16 ally2 hhd[12787]: /nix/store/5gldb5b71w2qk073xcvkpbzliwdwv29p-set-environment: line 15: warning: setlocale: LC_COLLATE: cannot change locale (de_AT.UTF-8): No such file or directory
> Apr 15 20:17:16 ally2 hhd[12787]: /nix/store/5gldb5b71w2qk073xcvkpbzliwdwv29p-set-environment: line 16: warning: setlocale: LC_CTYPE: cannot change locale (en_US.UTF-8): No such file or directory
> Apr 15 20:17:16 ally2 hhd[12787]: /nix/store/5gldb5b71w2qk073xcvkpbzliwdwv29p-set-environment: line 21: warning: setlocale: LC_NUMERIC: cannot change locale (de_AT.UTF-8): No such file or directory
> Apr 15 20:17:16 ally2 hhd[12787]: /nix/store/5gldb5b71w2qk073xcvkpbzliwdwv29p-set-environment: line 24: warning: setlocale: LC_TIME: cannot change locale (de_AT.UTF-8): No such file or directory
> Apr 15 20:17:18 ally2 hhd[12794]: /nix/store/5gldb5b71w2qk073xcvkpbzliwdwv29p-set-environment: line 15: warning: setlocale: LC_COLLATE: cannot change locale (de_AT.UTF-8): No such file or directory
> Apr 15 20:17:18 ally2 hhd[12794]: /nix/store/5gldb5b71w2qk073xcvkpbzliwdwv29p-set-environment: line 16: warning: setlocale: LC_CTYPE: cannot change locale (en_US.UTF-8): No such file or directory
> ```

I have this too, however I see it too on other programs too (ssh when running a command iirc) so I assumed it wasn't an hhd issue
