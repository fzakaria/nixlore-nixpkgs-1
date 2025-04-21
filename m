From: "FKouhai" <FKouhai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: cebra
Date: Mon, 21 Apr 2025 21:49:07 +0000
Message-ID: <395603.c2819571784@nixpkgs.nixlore.dev>
In-Reply-To: <395603@nixpkgs.nixlore.dev>
References: <395603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/395603#issuecomment-2819571784
X-GitHub-Login: FKouhai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was taking a quick look at this, so far it does not look good, it does not look like it can build without this module `literate_dataclasses` which is not only not on nixpkgs, but does not seem to have its source code available on github either.
https://pypi.org/project/literate-dataclasses/
and the library seems like it hasn't been maintained in quite some time as well.

I could throw out a PR that does not make any import testing since it seems to build without it, tho Im unsure it would work out of the box
