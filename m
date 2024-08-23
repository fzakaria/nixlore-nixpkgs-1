From: "oluceps" <oluceps@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot remount /etc while rebuilding with `etc.overlay` enabled
Date: Fri, 23 Aug 2024 15:01:11 +0000
Message-ID: <303262.c2307272674@nixpkgs.nixlore.dev>
In-Reply-To: <303262@nixpkgs.nixlore.dev>
References: <303262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303262#issuecomment-2307272674
X-GitHub-Login: oluceps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you provide kernel logs with `dmesg` for this mount call? Otherwise I cannot tell what's going on. It looks like it fails to mount the metadata image.

I haven't seen any kernel log related to this, and it's hard to reproduce. I'll stay in this nixpkgs revision for weeks to see if I can reproduce it.

```
journalctl -k -p 5 --since 14:00
```
https://pb.nyaw.xyz/on-toucan.txt

Maybe? related https://github.com/NixOS/nixpkgs/issues/333999
