From: "cmm" <cmm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacs, (emacs30-nox): emacsPackages no longer visible(?) to emacs
Date: Mon, 24 Mar 2025 11:56:28 +0000
Message-ID: <388829.c2747876285@nixpkgs.nixlore.dev>
In-Reply-To: <388829@nixpkgs.nixlore.dev>
References: <388829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/388829#issuecomment-2747876285
X-GitHub-Login: cmm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the problem is back as of yesterday.
EDIT the only affected package for me seems to be `git-gutter-fringe` (it depends on `git-gutter` and `fringe-helper`, neither of which got installed automatically)
