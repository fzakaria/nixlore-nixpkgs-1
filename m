From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS fails to mount partitions with "label=partitionlabel" because it is wrongly using by-label instead of by-partlabel
Date: Sat, 02 Dec 2023 23:00:34 +0000
Message-ID: <271731.c1837274645@nixpkgs.nixlore.dev>
In-Reply-To: <271731@nixpkgs.nixlore.dev>
References: <271731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271731#issuecomment-1837274645
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > You cannot mount a partition (partlabel)
> 
> I mean, that's literally what I'm doing to workaround this bug, via `device = /dev/disk/by-partlabel/mypartition`

Not really what I meant, I meant adding `.partlabel` as an option.

> Perhaps the name of `.label` should be changed to something less ambiguous.

`.label` means label, they're quite literally the same word, I fail to see the ambiguity. If you'd like `.partlabel` perhaps a PR is in order?
