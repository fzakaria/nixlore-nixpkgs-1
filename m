From: "Dietr1ch" <Dietr1ch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `steam`: Steam doesn't work with gamemode
Date: Thu, 13 Mar 2025 13:03:07 +0000
Message-ID: <389142.c2721182631@nixpkgs.nixlore.dev>
In-Reply-To: <389142@nixpkgs.nixlore.dev>
References: <389142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/389142#issuecomment-2721182631
X-GitHub-Login: Dietr1ch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Have you measured an actual improvement from enabling it?

Yes, I've seen significant drops in max frame time in CS2 together with a boost in average fps.
I've been running `renice` manually for a while and can tell when I forget to do it as low frame times are noticeable on high refresh rate screens.

I know games can really benefit from core parking in higher end CPUs with many cores and multiple NUMA nodes.
Also, having gamemode work properly allows you to keep your power profile on powersave unless you are gaming (or using other applications that require more power or low latency, but except for blender that's probably not on steam).
