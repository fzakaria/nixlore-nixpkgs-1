From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam: Game "Lost But Found" has no audio
Date: Fri, 10 Jan 2025 04:24:26 +0000
Message-ID: <371413.c2581715380@nixpkgs.nixlore.dev>
In-Reply-To: <371413@nixpkgs.nixlore.dev>
References: <371413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371413#issuecomment-2581715380
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I figured out that the games uses likely the first audio output device instead of the default. I reported that issue upstream at the game developers discord.

https://discord.com/channels/1156457959044419584/1325876929668186174

A workaround is to switch the audio routing, e.g. using pavucontrol
