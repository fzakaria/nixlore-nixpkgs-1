From: "ahydronous" <ahydronous@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS fails to mount partitions with "label=partitionlabel" because it is wrongly using by-label instead of by-partlabel
Date: Sat, 02 Dec 2023 22:47:12 +0000
Message-ID: <271731.c1837272575@nixpkgs.nixlore.dev>
In-Reply-To: <271731@nixpkgs.nixlore.dev>
References: <271731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271731#issuecomment-1837272575
X-GitHub-Login: ahydronous
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You cannot mount a partition (partlabel)

I mean, that's literally what I'm doing to workaround this bug, via `device = /dev/disk/by-partlabel/mypartition`

Perhaps the name of `.label` should be changed to something less ambiguous.
