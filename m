From: "iskarian" <iskarian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/plymouth: plymouth-switch-root-initramfs run on stage2 systemd
Date: Wed, 19 Aug 2026 19:47:10 +0000
Message-ID: <395008.c5347183785@nixpkgs.nixlore.dev>
In-Reply-To: <395008@nixpkgs.nixlore.dev>
References: <395008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395008#issuecomment-5347183785
X-GitHub-Login: iskarian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Applying these changes seemed to work for me! It removed the `sd-umoun` lines from my shutdown log. Perhaps someone is around now who could review?

I do still have a single shutdown line, but I believe it is unrelated:
```
watchdog: watchdog0: watchdog did not stop!
```
