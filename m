From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unix-privesc-check: init at 1.4
Date: Mon, 12 Feb 2024 20:00:23 +0000
Message-ID: <287629.c1939466848@nixpkgs.nixlore.dev>
In-Reply-To: <287629@nixpkgs.nixlore.dev>
References: <287629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287629#issuecomment-1939466848
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is weird. I'm launching the same command but I get no errors:
```
./result/bin/unix-privesc-check standard

Assuming the OS is: linux
Starting unix-privesc-check v1.4 ( http://pentestmonkey.net/tools/unix-privesc-check )

This script checks file permissions and other settings that could allow
local users to escalate privileges.

Use of this script is only permitted on systems which you have been granted
legal permission to perform a security assessment of.  Apart from this 
condition the GPL v2 applies.

Search the output below for the word 'WARNING'.  If you don't see it then
this script didn't find any problems.


############################################
Recording hostname
############################################
nixos

############################################
Recording uname
############################################
Linux nixos 6.1.77 #1-NixOS SMP PREEMPT_DYNAMIC Mon Feb  5 20:13:03 UTC 2024 x86_64 GNU/Linux
...
```
@K900 do you have an idea why @MinerSebas is getting a different behavior?
