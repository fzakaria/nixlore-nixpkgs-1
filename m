From: "elfenermarcell" <elfenermarcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemctl status reports system running "since" unix epochish (55 years ago)
Date: Thu, 17 Apr 2025 13:23:40 +0000
Message-ID: <394889.c2812894683@nixpkgs.nixlore.dev>
In-Reply-To: <394889@nixpkgs.nixlore.dev>
References: <394889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/394889#issuecomment-2812894683
X-GitHub-Login: elfenermarcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

More weirdness: `uptime` shows the same time as `systemctl status` but `w` shows the correct boot time:
```
$ uptime 
 15:19:54  up 231 days 22:29,  1 user,  load average: 0.00, 0.00, 0.00

$ w
 15:19:59 up 3 days, 13:52,  3 users,  load average: 0.00, 0.00, 0.00
USER     TTY        LOGIN@   IDLE   JCPU   PCPU WHAT
...
```
