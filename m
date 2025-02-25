From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Showing "No space left on device" even though clearly having enough space
Date: Tue, 25 Feb 2025 11:50:07 +0000
Message-ID: <368739.c2681697687@nixpkgs.nixlore.dev>
In-Reply-To: <368739@nixpkgs.nixlore.dev>
References: <368739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368739#issuecomment-2681697687
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have an old and pretty busted battery that I treat as an UPS, so no good advice there. Performance … I don't do that much stuff for performance, and I think even what I do with cpufreq is CPU-generation-specific and done in a way conflicting with what NixOS boot scripts do. 

As for quality of life — people tell you that application isolation is security. Namespaces are OK but not super good at that from that point of view; but really, you should think of isolation as a quality of life feature. Should this program do anything with sound at all? Should this program think it has only one profile per user? Should this program have network access? Suddenly, all those questions become uniform command-line switches!
