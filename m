From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qutebrowser(fix): use pip install
Date: Fri, 12 Jul 2024 18:34:02 +0000
Message-ID: <326464.c2226159616@nixpkgs.nixlore.dev>
In-Reply-To: <326464@nixpkgs.nixlore.dev>
References: <326464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326464#issuecomment-2226159616
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > @dotlambda, why did you mark this as a draft?
> 
> I first want to research how distutils is pulled in.

It's not anywhere in the qutebrowser repo, I already dug around in there. It's coming from some internal setup.py functionality apparently. The error message is too opaque to be clear, and I didn't bother going any deeper.

I also considered if I should open a PR upstream for this change.
