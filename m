From: "dupdrop" <dupdrop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: License of `ibmcloud-cli`
Date: Sun, 23 Jun 2024 18:05:06 +0000
Message-ID: <321992.c2185256353@nixpkgs.nixlore.dev>
In-Reply-To: <321992@nixpkgs.nixlore.dev>
References: <321992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/321992#issuecomment-2185256353
X-GitHub-Login: dupdrop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please use the [bug report template](https://github.com/NixOS/nixpkgs/issues/new?assignees=&labels=0.kind%3A+bug&projects=&template=bug_report.md&title=) next time, which would've included pinging the actual maintainer of this package for them to look at this and voice their opinion (CC @emilytrau). As it stands, this is just shouting into the void.

Gotcha, my bad.

Even with `sourceProvenance = with sourceTypes; [ binaryNativeCode ];`, a reasonable user would assume that Apache 2 implies that the source code is available somewhere, but unfortunately it isn't.

I don't consider a "free to use binary blob" to be free software, but in light of the license information in the tarball it's a moot point, because of that "Prohibited Uses" clause.
