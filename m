From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feature request: new meta attr for source code repository
Date: Fri, 15 Mar 2024 22:15:06 +0000
Message-ID: <293838.c2000573924@nixpkgs.nixlore.dev>
In-Reply-To: <293838@nixpkgs.nixlore.dev>
References: <293838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293838#issuecomment-2000573924
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let me be the devil's advocate here.

What is your goal here, by providing `meta.repository`? It is just an eye-candy view of the VCS? Or is the repository itself?

   Will you prefer a webpage ready to be opened in a web browser, like [this GitWeb interface for GCC](https://gcc.gnu.org/git/gitweb.cgi?p=gcc.git) or this [mirror of GNU Emacs](https://github.com/emacs-mirror/emacs)?

  Or the URL for the repo ready to be consumed by Git, like this from GCC - git://gcc.gnu.org/git/gcc.git - or this from Emacs - git.savannah.gnu.org/git/emacs.git?

`meta.repository` only makes sense if it can be used as input for a `git` command (or the corresponding for other VCSes).
