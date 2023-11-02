From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: sshttp
Date: Thu, 02 Nov 2023 18:51:47 +0000
Message-ID: <264652.c1791354355@nixpkgs.nixlore.dev>
In-Reply-To: <264652@nixpkgs.nixlore.dev>
References: <264652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/264652#issuecomment-1791354355
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi, here's my first draft of a working `default.nix` you can use to build this.
>
> \<snip\>
>
> I'm waiting on my first ever PR to get some feedback, but after I do I'll make another and add this one. If anyone would like to before I get the chance that's ok too.

The license is 4-clause BSD, not MIT. And usually something like `mkdir -p $out; cp -r * $out` would be in the installPhase. Also set `platforms = platforms.linux`, unless the program really only works on x86.
