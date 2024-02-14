From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tandoor-recipes: Import error when running manage.py
Date: Wed, 14 Feb 2024 10:16:27 +0000
Message-ID: <287956.c1943455748@nixpkgs.nixlore.dev>
In-Reply-To: <287956@nixpkgs.nixlore.dev>
References: <287956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/287956#issuecomment-1943455748
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That way everything works the way the upstream docs say they should.

But it doesn't, because the environment variables (i.e: the configuration) is not going to be the same outside the service and inside the service. That's why we add the wrapper.

And in general, the documentation does _not_ apply for NixOS, so whether one should spell it `manage.py` or something else is really not an issue.
