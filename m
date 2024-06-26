From: "aryanjassal" <aryanjassal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: `python3Packages.flax`
Date: Wed, 26 Jun 2024 07:58:34 +0000
Message-ID: <322586.c2191061015@nixpkgs.nixlore.dev>
In-Reply-To: <322586@nixpkgs.nixlore.dev>
References: <322586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322586#issuecomment-2191061015
X-GitHub-Login: aryanjassal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It pretty explicitly tells you that python 3.12 is unsupported for the `ipython-genutils` dependency, not sure what more can be done here?

I looked at the package information on [mynixos.com](https://mynixos.com) and it stated that the `python312Packages.flax` was not broken, which is why I was confused. My proposed solution would be to simply change the metadata to reflect that.

> btw, neither of these errors are related to flax.

I guess you're right about that. This issue is no longer about `python3Packages.flax`'s build failure, so I will be closing it then.
