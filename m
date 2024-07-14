From: "hasrthur" <hasrthur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nvidia-x11-555.58.02-6.9.9.drv
Date: Sun, 14 Jul 2024 20:48:15 +0000
Message-ID: <327116.c2227478710@nixpkgs.nixlore.dev>
In-Reply-To: <327116@nixpkgs.nixlore.dev>
References: <327116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327116#issuecomment-2227478710
X-GitHub-Login: hasrthur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Kiskae you were right - the problem is on my side: I disabled xmp1 for the memory in the bios and I managed to install both latest kernel and stable nvidia drivers. 
```console
❯ uname -a
Linux nixos 6.9.9 #1-NixOS SMP PREEMPT_DYNAMIC Thu Jul 11 10:51:24 UTC 2024 x86_64 GNU/Linux

~
❯ cat /etc/current-system-packages | grep nvidia
nvidia-settings-555.58.02
nvidia-x11-555.58.02-6.9.9
```

Thank you for your help!
