From: "ahydronous" <ahydronous@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS fails to mount partitions with "label=partitionlabel" because it is wrongly using by-label instead of by-partlabel
Date: Sun, 03 Dec 2023 01:23:09 +0000
Message-ID: <271731.c1837301360@nixpkgs.nixlore.dev>
In-Reply-To: <271731@nixpkgs.nixlore.dev>
References: <271731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271731#issuecomment-1837301360
X-GitHub-Login: ahydronous
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

. .label means label, they're quite literally the same word, I fail to see the ambiguity. If you'd like .partlabel perhaps a PR is in order?

... you cannot see how `by-label` and `by-partlabel` are horribly ambiguous?
Not to mention that calling `by-label` a label is wrong these days, its called partition **name**, precisely to prevent this ambiguity and confusion.
