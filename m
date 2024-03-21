From: "anthr76" <anthr76@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gamescope: Does not work with lutris
Date: Thu, 21 Mar 2024 05:29:00 +0000
Message-ID: <292620.c2011248963@nixpkgs.nixlore.dev>
In-Reply-To: <292620@nixpkgs.nixlore.dev>
References: <292620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292620#issuecomment-2011248963
X-GitHub-Login: anthr76
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm facing this when trying to set launch options on a game with steam for example:

`gamescope -W 3840 -H 2160 -r 60 -- %command%`

Results in:

`failed to inherit capabilities: Operation not permittedUploaded AppInterfaceStats to Steam`
