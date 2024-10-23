From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: codium
Date: Wed, 23 Oct 2024 23:32:58 +0000
Message-ID: <316833.c2433778013@nixpkgs.nixlore.dev>
In-Reply-To: <316833@nixpkgs.nixlore.dev>
References: <316833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/316833#issuecomment-2433778013
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can those that are interested in Codium please comment why this should be added?

I went through the upstream patchset a while ago and again just now due to the ping and I really fail to see what Codium is supposed to add on top of VSCodium that would be of value in nixpkgs.

2 of the 3 things listed on the homepage are not applicable to nixpkgs, rendering this as a VSCodium fork that prefers and restores the VS Code logo for whatever reason and lacks behind upstream, just like the other projects of the author.

Projects of this author have some backstory in nixpkgs, so I lean towards closing this issue.
We really don't need more questionable one-man-army forks of software that lack behind upstream, fail to respond to security issues in a timely manner and add almost no value to their upstream variants.

So again, those that want Codium in nixpkgs, please shine some light on why.
I obviously have strong opinions on this, but open to leaving this package request open as-is if provided with some reasons why.
