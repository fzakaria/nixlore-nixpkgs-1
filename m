From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ability to change xserver package
Date: Fri, 11 Jul 2025 09:47:22 +0000
Message-ID: <419940.c3061559602@nixpkgs.nixlore.dev>
In-Reply-To: <419940@nixpkgs.nixlore.dev>
References: <419940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419940#issuecomment-3061559602
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think Ariadne Conill from Alpine made a really good point here: https://social.treehouse.systems/@ariadne/114768921289154195

> i don’t wish to wade through debates on whether parents of trans children should be lynched in order to ascertain relevant data for security maintenance of xlibre.  that is why i put a security hold on it in alpine.  we shouldn’t have to deal with that shit just to do our work on the security team…

The upstream's behavior is not only an issue for the direct distro maintainers, but given that we are talking about a component that sits deep in the stack this also involves folks like the security team who shouldn't have to be dealing with a downstream like this.

Given that the issue "Ability to change the xserver package" is fulfilled thanks to overlays, and that therefore anybody can package XLibre outside of Nixpkgs, I vote for closing this issue
