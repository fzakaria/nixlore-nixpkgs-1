From: "arjan-s" <arjan-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.qtile: 0.29.0 -> 0.31.0 and python313Packages.qtile-extras: 0.29.0 -> 0.31.0
Date: Tue, 21 Jan 2025 11:22:50 +0000
Message-ID: <371737.c2604453778@nixpkgs.nixlore.dev>
In-Reply-To: <371737@nixpkgs.nixlore.dev>
References: <371737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371737#issuecomment-2604453778
X-GitHub-Login: arjan-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I know... No idea why it doesn't work...
I found that Xwayland is actually started on login, but it quits or is killed soon after:
```
jan 21 12:12:04 laptop systemd-coredump[4799]: Process 4798 (Xwayland) of user 1000 terminated abnormally with signal 6/ABRT, processing...
jan 21 12:12:04 laptop systemd[1]: Started Process Core Dump (PID 4799/UID 0).
jan 21 12:12:04 laptop systemd-coredump[4800]: [🡕] Process 4798 (Xwayland) of user 1000 dumped core.
                                                  
                                                  Module libxcb.so.1 without build-id.
                                                  Module libkeyutils.so.1 without build-id.
<snip>
```
