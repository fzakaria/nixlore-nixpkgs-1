From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking issue] Emacs updates and QOL cleanups
Date: Sun, 21 Sep 2025 03:28:57 +0000
Message-ID: <331060.c3315470657@nixpkgs.nixlore.dev>
In-Reply-To: <331060@nixpkgs.nixlore.dev>
References: <331060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/331060#issuecomment-3315470657
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should we do the same?

I still do no understand what is your proposal.  Please be clear.

---

More details:

We have both MELPA (emacs.pkgs.melpaPackages) and MELPA stable (emacs.pkgs.melpaStablePackages) in nixpkgs. 

We prefer MELPA over MELPA stable. So when you do not spicify where a package is from, it is from MELPA. For example, emacs.pkgs.magit is actually emacs.pkgs.melpaPackages.magit.
