From: "rukmal" <rukmal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Audio system not working after an system upgrade on my thinkpad x1yoga gen5
Date: Tue, 13 Aug 2024 01:44:13 +0000
Message-ID: <330685.c2285186374@nixpkgs.nixlore.dev>
In-Reply-To: <330685@nixpkgs.nixlore.dev>
References: <330685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330685#issuecomment-2285186374
X-GitHub-Login: rukmal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm having the same issue on a Lenovo Thinkpad X1 12th Gen, with the kernel `6.10.3 #1-NixOS SMP PREEMPT_DYNAMIC Sat Aug  3 07:01:09 UTC 2024 x86_64 GNU/Linux`.

I was able to get the speakers working by just using pulseaudio instead:

```
  # Enable sound with pipewire.
  sound.enable = true;
  hardware.pulseaudio.enable = true;
```
