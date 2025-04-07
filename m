From: "SohamG" <SohamG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.digimend: 13 -> 13-unstable-2025-01-02
Date: Mon, 07 Apr 2025 21:54:12 +0000
Message-ID: <396730.c2784716118@nixpkgs.nixlore.dev>
In-Reply-To: <396730@nixpkgs.nixlore.dev>
References: <396730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396730#issuecomment-2784716118
X-GitHub-Login: SohamG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

People involved in digimend have said (https://github.com/NixOS/nixpkgs/issues/363873) that its preferred to use upstream Linux (ie newer kernels) as Digimend itself is 1) unmaintained 2) downstream of the development in the kernel. 

I came to know of this after I opened my PR, and I am now of the opinion that there is little benefit in maintaining this unless support for old kernels is a high priority goal. IMO, generally using a newer kernel just means more features (for free!) so I don't find it that critical. Moreover, it is clear that Digimend is no longer actively maintained.

I am hesitant to give an affirmative review for these reasons (not that my review means much...)
