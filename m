From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zen-browser: init at 1.0.1-a.22
Date: Wed, 11 Dec 2024 03:13:10 +0000
Message-ID: <347222.c2533529973@nixpkgs.nixlore.dev>
In-Reply-To: <347222@nixpkgs.nixlore.dev>
References: <347222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347222#issuecomment-2533529973
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> > May i ask why? From what i understand, the main reason is security issues. Isn't almost every piece of software have some issues in terms of security? I'm pretty sure that many people will rather choose to have a package faster with some vulnerabilities, then not have a package and wait an uncertain amount of time for upstream fix. I may be completely wrong, please explain it to me.

It's not just security issues it also includes major breaking changes, until it's stable the solution is build from my pr.


> Every software have security issue. It's true that they exists but they are not discover. here we have well known security issues (see [Mozilla Foundation Security Advisory 2024-63](https://www.mozilla.org/en-US/security/advisories/mfsa2024-63/)) and the editor recommendation is to update the software.

Yes this is true, but for most browsers that people are using, require it to be up to date and with no vulnerabilities.


> Furthermore when you download/install software you except it not to be a security issue you and don't have to make some research to check that the program is vulnerable. Also the program can be used as dependencies of an other one. If you need to check all the package and derivation of your system don't use NixOS, use Gentoo and build all your package from source.

At the moment it is because it's in beta not fully stable and it may miss a FF version that patches FF vulnerabilities or changes the way of the package.


> Here we are speaking of a program that is always open and has a huge attack surface so no It's not a good idea to publish that. In case you want the derivation build it your self (`nix run github:Eveeifyeve/nixpkgs/zen-browser#zen-browser`).

Or add it to your channels or add it to your flake.
