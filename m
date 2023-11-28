From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: proposal: nixos-stable branch
Date: Tue, 28 Nov 2023 08:14:13 +0000
Message-ID: <266149.c1829307875@nixpkgs.nixlore.dev>
In-Reply-To: <266149@nixpkgs.nixlore.dev>
References: <266149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/266149#issuecomment-1829307875
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> warning in nixos activation script if date is too far in the future?

Coincidentally, yesterday I learned that `hostnamectl` already shows remaining OS support time:

```
$ hostnamectl 
[...]
    Operating System: NixOS 23.05 (Stoat)             
      OS Support End: Sun 2023-12-31
OS Support Remaining: 1month 2d
[...]
```

(I guess it knows thanks to `SUPPORT_END=` in `/etc/os-release`.)
