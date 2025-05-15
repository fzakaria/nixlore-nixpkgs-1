From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/README: Document security expectations for new packages
Date: Thu, 15 May 2025 12:37:10 +0000
Message-ID: <405187.c2883667881@nixpkgs.nixlore.dev>
In-Reply-To: <405187@nixpkgs.nixlore.dev>
References: <405187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405187#issuecomment-2883667881
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you think there is something actually missing from this, then make a proper review. As it stands, i wouldn't even know what you mean by a "documented link ".

Gecko is listed explicitly (see https://github.com/NixOS/nixpkgs/blob/53dcd98bdd148780f5c3be1265af071e4996457d/pkgs/README.md?plain=1#L45). If your "documented link" is supposed to point to Gecko upstream guidelines: No. Putting external links that point out of the readme is a bad idea, something i will NOT do. It should be possible to understand all expectations without visiting different websites.

Doing the research about upstream (and for forks, upstream of upstream) is the job of a packager. Putting something about Zen in here feels oddly specific, and was your job when you opened that Zen PR. Yes this readme update was opened to specifically shut down questionable browser forks from actively endangering users - that does not mean we should start bloating our docs.

There might not even be an upstream document, Gecko upstream is free software - they won't stop forks from being created. It is on the package repositories to enforce standards for whatever is being packaged, not the original project. This *is* that documentation.

Other maintainers might even apply hard time limits, like the 48-72h mentioned in emilys comment. While i would agree those limits would be helpful to judge, this readme update is the first step to improving the (currently messy) situation. I won't put explicit limits in here (yet), as those would likely need even more consideration better suited for an RFC.
