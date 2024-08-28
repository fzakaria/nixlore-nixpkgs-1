From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.05] microcodeIntel: 20240531 -> 20240813
Date: Wed, 28 Aug 2024 13:21:26 +0000
Message-ID: <335589.c2315305335@nixpkgs.nixlore.dev>
In-Reply-To: <335589@nixpkgs.nixlore.dev>
References: <335589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335589#issuecomment-2315305335
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > No, just waiting a bit for complaints on unstable. If there's none in a week's time or so, we can merge.
> 
> Isn't this the update fixing the self-destruct through elevated voltages issue on the 13th gen CPUs though? If so, delay might cause hardware degradation.

No, that specific update is not applicable from OS level but it needs to be applied much earlier by the BIOS firmware. So Intel doesn't want to pubiish that update in order to avoid "confusion" and thus open source firmware projects like coreboot are not able to ship the update. See https://github.com/intel/Intel-Linux-Processor-Microcode-Data-Files/issues/81

However, the new release also contains updates with security fixes.
