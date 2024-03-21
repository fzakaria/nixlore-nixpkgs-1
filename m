From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feature request: new meta attr for source code repository
Date: Thu, 21 Mar 2024 11:50:04 +0000
Message-ID: <293838.c2012062039@nixpkgs.nixlore.dev>
In-Reply-To: <293838@nixpkgs.nixlore.dev>
References: <293838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293838#issuecomment-2012062039
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> citation needed

Example: that person hit by _a transient value only reachable by ofborg-eval recursing for derivations_.

> also, making a value default to another value is extremely common throughout all of programming.

_Explicit is better than implicit._

\- [Zen of Python](https://peps.python.org/pep-0020/)

> any change has the potential to cause issues down the line. but you know what we do? we fix those issues.

Avoiding issues by taking preventative measures is usually something we do too. 
Fixing the issues before they appear - it's a kind of magic!

> i put a lot of work into those two lines of code and considered a lot of factors, down to stuff like making sure the error message you got when typing meta.repository on a package with the field unset actually points to the right piece of code.

Hit by _a transient value only reachable by ofborg-eval recursing for derivations_.

> also, the stability of metadata fields has never been an important priority in nixpkgs, which i can tell because i've found a large number of obviously invalid urls just sitting around.

Is this an argument for progressive degradation and uselessness of `meta` (including to pinging maintainers that didn't touch their forks for years) or for tool-assisted sprints fixing this issue?
