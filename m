From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `lib.fileset.fileFilter` should allow filtering by file subpath/components
Date: Thu, 23 Nov 2023 22:15:00 +0000
Message-ID: <269504.c1824962634@nixpkgs.nixlore.dev>
In-Reply-To: <269504@nixpkgs.nixlore.dev>
References: <269504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269504#issuecomment-1824962634
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This would be the most powerful function, and users catch on to that. If the function can do anything, so can they. However, their sets will require more computation at evaluation time, and there's a good chance they'll be harder to read.

Meanwhile, I haven't seen a concrete use case that needs such a function. Do you have a real world motivating use case for this?
("parity with filterSource" would be one or a few degrees short of _real world_.)
