From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS fails to mount partitions with "label=partitionlabel" because it is wrongly using by-label instead of by-partlabel
Date: Sun, 03 Dec 2023 01:41:07 +0000
Message-ID: <271731.c1837304448@nixpkgs.nixlore.dev>
In-Reply-To: <271731@nixpkgs.nixlore.dev>
References: <271731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271731#issuecomment-1837304448
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> calling `by-label` a label is wrong these days, its called partition **name**

I think you're confused, `by-label` is not a property of a partition, so "partition name" would be horribly wrong. https://www.mankier.com/8/mke2fs calls it a "volume label".

Anyway, think I've made my original point clearly enough, if others feel differently I leave it up to them.
