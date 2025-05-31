From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] emacs: bump elisp packages
Date: Sat, 31 May 2025 05:09:41 +0000
Message-ID: <412569.c2924313004@nixpkgs.nixlore.dev>
In-Reply-To: <412569@nixpkgs.nixlore.dev>
References: <412569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412569#issuecomment-2924313004
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

EDIT: It seems to be a an issue on my end.  CI works well.  My GitHub webpage was not updated before I refreshed it.  Sorry for the ping.

---

Why does CI not 1) request (tag) code owners for review 2) add labels like `6.topic: emacs` and `10.rebuild-linux: 0`? @wolfgangwalther I see you working on CI recently, do you have any ideas?  FWIW, these packages are not built on hydra for now.

https://github.com/NixOS/nixpkgs/pull/408058 is the last similar PR and CI there worked fine.
