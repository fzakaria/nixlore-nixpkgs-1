From: "marcusramberg" <marcusramberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nim_lk: 20240210 -> 20240510
Date: Fri, 10 May 2024 10:40:15 +0000
Message-ID: <310553.r2049812920@nixpkgs.nixlore.dev>
In-Reply-To: <310553@nixpkgs.nixlore.dev>
References: <310553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310553#pullrequestreview-2049812920
X-GitHub-Login: marcusramberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Change lgtm,

I'm wondering about something tho, when I test nim_lk in nimdow, I see the following

```
[nix-shell:~/Source/nimdow]$ ~/.cache/nixpkgs-review/pr-310553/results/nim_lk/bin/nim_lk
Cloning into 'packages'...
remote: Enumerating objects: 16, done.
remote: Counting objects: 100% (16/16), done.
remote: Compressing objects: 100% (14/14), done.
remote: Total 16 (delta 1), reused 6 (delta 0), pack-reused 0
Receiving objects: 100% (16/16), 163.17 KiB | 2.97 MiB/s, done.
Resolving deltas: 100% (1/1), done.
SIGBUS: Illegal storage access. (Attempt to read from nil?)
Bus error: 10
```
on both x86-linux and aarch64-darwin 

this also happens with nim_lk in master tho.
