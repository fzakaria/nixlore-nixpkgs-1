From: "MrScriptX" <MrScriptX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Upgrading the kernel wipes sudo and su pam.d files
Date: Thu, 30 Nov 2023 20:59:42 +0000
Message-ID: <270373.c1834552137@nixpkgs.nixlore.dev>
In-Reply-To: <270373@nixpkgs.nixlore.dev>
References: <270373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/270373#issuecomment-1834552137
X-GitHub-Login: MrScriptX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They aren't but deleting them and rebooting is working indeed. But if I rebuild the system, the problem comes back. As additional info, what I thought were empty files, it seems that there are logs written into it.

```
==> (lesspipe 2.07) append : to filename to view the original empty file
/nix/store/mx3dnwnsaaw7qaf8za28hbkp2y0p6k7i-lesspipe-2.07/bin/.lesspipe.sh-wrapped: line 195: strings: command not found
```

I'm not sure if this is a less log telling me the file is corrupt, or if it's actual text inside the file.
