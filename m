From: "nvmd" <nvmd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kodi: 20.5 -> 21.0
Date: Tue, 16 Apr 2024 15:00:43 +0000
Message-ID: <303497.c2059307589@nixpkgs.nixlore.dev>
In-Reply-To: <303497@nixpkgs.nixlore.dev>
References: <303497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303497#issuecomment-2059307589
X-GitHub-Login: nvmd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Maybe we should keep the regular ffmpeg variant here, "full" doesn't seem to provide any additional value.
> 
> i'm not sure about that... i see a couple things which could be desirable, including bluray support
> 
> then again, we don't currently use `-full` so i guess that belongs in a separate PR if someone else wanted to pursue that
> 
> thanks for mentioning, i made the change 👍

I've noticed the bluray too, and samba, for example. But kodi seems to use other libraries for those features, `libbluray` and `samba` respectively. Thus shouldn't be a problem at least for these two.
